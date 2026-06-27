//
//  SecurityLogEvent.swift
//  SecurityScannerApp
//
//  Created by Developer on 26.06.2026.
//

import Foundation

struct SecurityLogEvent: Identifiable {
  let id = UUID()
  let time: String
  let source: String
  let title: String
  let path: String
  let rating: FileRating
  let action: String
}
