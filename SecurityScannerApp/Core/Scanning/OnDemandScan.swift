//
//  OnDemandScan.swift
//  SecurityScannerApp
//
//  Created by Developer on 25.06.2026.
//

import Foundation

final class OnDemandScan {
  private let ruleMatcher: RuleMatcher
  
  init(ruleMatcher: RuleMatcher = RuleMatcher()) {
    self.ruleMatcher = ruleMatcher
  }
  
  func scan(folderURL: URL, rules: [SecurityRule]) throws -> [ScanResult] {
    let fileURLs = try collectFiles(in: folderURL)
    
    return fileURLs.map { fileURL in
      let matchResult = ruleMatcher.match(
        fileURL: fileURL,
        rules: rules
      )
      
      return ScanResult(
        fileURL: fileURL,
        rating: matchResult.rating,
        matchedRule: matchResult.matchedRule,
        sha256: try? FileHasher.sha256(for: fileURL),
        fileSize: try? fileSize(for: fileURL)
      )
    }
  }
  
  private func collectFiles(in folderURL: URL) throws -> [URL] {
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
  
  private func fileSize(for fileURL: URL) throws -> Int64 {
    let values = try fileURL.resourceValues(forKeys: [.fileSizeKey])
    return Int64(values.fileSize ?? 0)
  }
}
