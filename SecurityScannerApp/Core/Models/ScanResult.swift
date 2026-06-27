//
//  ScanResult.swift
//  SecurityScannerApp
//
//  Created by Developer on 25.06.2026.
//

import Foundation

struct ScanResult: Identifiable {
  let id = UUID()
  let fileURL: URL
  let rating: FileRating
  let matchedRule: SecurityRule?
  let sha256: String?
  let fileSize: Int64?
  
  var path: String {
    fileURL.path
  }
  
  var fileName: String {
    fileURL.lastPathComponent
  }
  
  var matchedRuleValue: String {
    matchedRule?.value ?? "No rule"
  }
  
  var formattedFileSize: String {
    guard let fileSize else { return "Unknown" }
    
    return ByteCountFormatter.string(
      fromByteCount: fileSize,
      countStyle: .file
    )
  }
}
