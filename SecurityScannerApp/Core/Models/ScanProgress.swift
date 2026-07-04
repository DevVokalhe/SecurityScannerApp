//
//  ScanProgress.swift
//  SecurityScannerApp
//
//  Created by Developer on 04.07.2026.
//

import Foundation

struct ScanProgress: Sendable {
  let scannedFiles: Int
  let totalFiles: Int
  let currentFolder: String
  
  var fraction: Double {
    guard totalFiles > 0 else { return 0 }
    return Double(scannedFiles) / Double(totalFiles)
  }
}
