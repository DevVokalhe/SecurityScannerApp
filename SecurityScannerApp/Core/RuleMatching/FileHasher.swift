//
//  FileHasher.swift
//  SecurityScannerApp
//
//  Created by Developer on 27.06.2026.
//

import Foundation
import CryptoKit

enum FileHasher {
  nonisolated static func sha256(for fileURL: URL) throws -> String {
    let data = try Data(contentsOf: fileURL)
    let digest = SHA256.hash(data: data)
    
    return digest
      .map { String(format: "%02x", $0) }
      .joined()
  }
}
