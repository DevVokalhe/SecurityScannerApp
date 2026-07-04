//
//  FileRating.swift
//  SecurityScannerApp
//
//  Created by Developer on 22.06.2026.
//

import SwiftUI

enum FileRating: String, CaseIterable, Hashable, Sendable {
  case trusted
  case unknown
  case malicious
  
  var title: String {
    switch self {
    case .trusted: "Trusted"
    case .unknown: "Unknown"
    case .malicious: "Malicious"
    }
  }
  
  var color: Color {
    switch self {
    case .trusted: .green
    case .unknown: .yellow
    case .malicious: .red
    }
  }
  
  var sortValue: Int {
    switch self {
    case .trusted: 0
    case .unknown: 1
    case .malicious: 2
    }
  }
}
