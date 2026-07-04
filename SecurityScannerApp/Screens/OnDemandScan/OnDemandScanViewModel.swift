//
//  OnDemandScanViewModel.swift
//  SecurityScannerApp
//
//  Created by Developer on 26.06.2026.
//

import Foundation
import Combine
import AppKit

@MainActor
final class OnDemandScanViewModel: ObservableObject {
  @Published private(set) var selectedFolderURL: URL?
  @Published private(set) var results: [ScanResult] = []
  @Published private(set) var isScanning = false
  @Published private(set) var isPaused = false
  @Published private(set) var errorMessage: String?
  @Published private(set) var progress: ScanProgress?
  
  @Published var sortOrder: [KeyPathComparator<ScanResult>] = [
      KeyPathComparator(\.fileName)
  ]

  var sortedResults: [ScanResult] {
      results.sorted(using: sortOrder)
  }
  
  private let ruleStore: RuleStore
  private let scanner: OnDemandScan
  private var scanTask: Task<Void, Never>?
  private var pauseController: PauseController?
  
  init(
    ruleStore: RuleStore,
    scanner: OnDemandScan
  ) {
    self.ruleStore = ruleStore
    self.scanner = scanner
  }
  
  func chooseFolder() {
    let panel = NSOpenPanel()
    panel.canChooseFiles = false
    panel.canChooseDirectories = true
    panel.allowsMultipleSelection = false
    panel.prompt = "Выбрать"
    
    if panel.runModal() == .OK {
      selectedFolderURL = panel.url
    }
  }
  
  func startScan() {
    guard let selectedFolderURL else { return }
    
    let pauseCtrl = PauseController()
    pauseController = pauseCtrl
    isScanning = true
    isPaused = false
    errorMessage = nil
    progress = nil
    results = []
    
    scanTask = Task {
      do {
        let rules = try ruleStore.fetchRules()
        
        for try await event in scanner.scanStream(
          folderURL: selectedFolderURL,
          rules: rules,
          pauseController: pauseCtrl
        ) {
          try Task.checkCancellation()
          while isPaused {
            try await Task.sleep(nanoseconds: 10_000_000)
          }
          switch event {
          case .progress(let newProgress):
            progress = newProgress
          case .result(let result):
            results.append(result)
          }
        }
      } catch is CancellationError {
        results = []
        progress = nil
        errorMessage = nil
      } catch {
        errorMessage = error.localizedDescription
      }
      
      isScanning = false
      isPaused = false
      scanTask = nil
      pauseController = nil
    }
  }
  
  func pauseScan() {
    guard isScanning, !isPaused else { return }
    isPaused = true
    Task { await pauseController?.pause() }
  }
  
  func resumeScan() {
    guard isScanning, isPaused else { return }
    isPaused = false
    Task { await pauseController?.resume() }
  }
  
  func cancelScan() {
    let ctrl = pauseController
    let task = scanTask
    Task {
      await ctrl?.resume()
      task?.cancel()
    }
    scanTask = nil
    isScanning = false
    isPaused = false
    pauseController = nil
  }
  
  func clearResults() {
    results = []
    progress = nil
    errorMessage = nil
  }
}
