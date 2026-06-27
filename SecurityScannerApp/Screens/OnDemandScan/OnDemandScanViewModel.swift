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
  @Published private(set) var errorMessage: String?
  
  private let ruleStore: RuleStore
  private let scanner: OnDemandScan
  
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
    
    isScanning = true
    errorMessage = nil
    
    Task {
      do {
        let rules = try ruleStore.fetchRules()
        let scanResults = try scanner.scan(
          folderURL: selectedFolderURL,
          rules: rules
        )
        
        results = scanResults
      } catch {
        errorMessage = error.localizedDescription
      }
      
      isScanning = false
    }
  }
  
  func clearResults() {
    results = []
  }
}
