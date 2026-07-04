//
//  OnDemandScan.swift
//  SecurityScannerApp
//
//  Created by Developer on 25.06.2026.
//

import Foundation

actor PauseController {
  private var isPaused = false
  private var waiters: [CheckedContinuation<Void, Never>] = []
  
  func pause() {
    isPaused = true
  }
  
  func resume() {
    isPaused = false
    let w = waiters
    waiters.removeAll()
    for continuation in w { continuation.resume() }
  }
  
  func waitIfPaused() async {
    guard isPaused else { return }
    await withCheckedContinuation { continuation in
      waiters.append(continuation)
    }
  }
}

final class OnDemandScan: Sendable {
  private let ruleMatcher: RuleMatcher
  
  init(ruleMatcher: RuleMatcher = RuleMatcher()) {
    self.ruleMatcher = ruleMatcher
  }
  
  nonisolated func scanStream(
    folderURL: URL,
    rules: [SecurityRule],
    pauseController: PauseController
  ) -> AsyncThrowingStream<OnDemandScanEvent, Error> {
    AsyncThrowingStream { continuation in
      Task.detached {
        do {
          let fileURLs = try self.collectFiles(in: folderURL)
          let totalFiles = fileURLs.count
          
          for (index, fileURL) in fileURLs.enumerated() {
            try Task.checkCancellation()
            await pauseController.waitIfPaused()
            try Task.checkCancellation()
            
            let currentFolder = fileURL
              .deletingLastPathComponent()
              .path
            
            let matchResult = self.ruleMatcher.match(
              fileURL: fileURL,
              rules: rules
            )
            
            let result = ScanResult(
              fileURL: fileURL,
              rating: matchResult.rating,
              matchedRule: matchResult.matchedRule,
              sha256: try? FileHasher.sha256(for: fileURL),
              fileSize: try? self.fileSize(for: fileURL)
            )
            
            continuation.yield(
              .progress(
                ScanProgress(
                  scannedFiles: index + 1,
                  totalFiles: totalFiles,
                  currentFolder: currentFolder
                )
              )
            )
            
            continuation.yield(.result(result))
          }
          
          continuation.finish()
        } catch is CancellationError {
          continuation.finish()
        } catch {
          continuation.finish(throwing: error)
        }
      }
    }
  }
  
  nonisolated private func collectFiles(in folderURL: URL) throws -> [URL] {
    guard let enumerator = FileManager.default.enumerator(
      at: folderURL,
      includingPropertiesForKeys: [.isRegularFileKey],
      options: [.skipsHiddenFiles]
    ) else {
      return []
    }
    
    var fileURLs: [URL] = []
    
    for case let fileURL as URL in enumerator {
      let values = try fileURL.resourceValues(
        forKeys: [.isRegularFileKey]
      )
      
      if values.isRegularFile == true {
        fileURLs.append(fileURL)
      }
    }
    
    return fileURLs
  }
  
  nonisolated private func fileSize(for fileURL: URL) throws -> Int64 {
    let values = try fileURL.resourceValues(forKeys: [.fileSizeKey])
    return Int64(values.fileSize ?? 0)
  }
}
