//
//  SecurityEvent.swift
//  SecurityScannerApp
//
//  Created by Developer on 22.06.2026.
//

import Foundation

struct SecurityEvent: Identifiable {
  let id = UUID()
  let time: String
  let title: String
  let path: String
  let rating: FileRating
}
