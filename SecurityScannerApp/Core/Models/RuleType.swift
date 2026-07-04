//
//  RuleType.swift
//  SecurityScannerApp
//
//  Created by Developer on 22.06.2026.
//

import Foundation

enum RuleType: String, CaseIterable, Hashable, Sendable {
  case path
  case hash
  case signature
  
  var title: String {
    switch self {
    case .path: "Path"
    case .hash: "Hash"
    case .signature: "Signature"
    }
  }
  
  var systemImage: String {
    switch self {
    case .path: "folder"
    case .hash: "number"
    case .signature: "signature"
    }
  }
}
