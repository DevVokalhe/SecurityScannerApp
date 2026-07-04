//
//  ScanResult.swift
//  SecurityScannerApp
//
//  Created by Developer on 25.06.2026.
//

import Foundation

struct ScanResult: Identifiable, Sendable {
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
  
  var sha256Text: String {
    sha256 ?? ""
  }
  
  var fileSizeValue: Int64 {
    fileSize ?? 0
  }
  
  var ratingSortValue: Int {
    rating.sortValue
  }
}
