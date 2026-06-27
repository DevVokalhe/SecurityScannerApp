//
//  RealtimeEvent.swift
//  SecurityScannerApp
//
//  Created by Developer on 26.06.2026.
//

import Foundation

struct RealtimeEvent: Identifiable {
  let id = UUID()
  let time: String
  let fileName: String
  let path: String
  let rating: FileRating
  let action: String
}
