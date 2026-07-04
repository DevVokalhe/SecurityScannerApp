//
//  SecurityRule.swift
//  SecurityScannerApp
//
//  Created by Developer on 27.06.2026.
//

import Foundation

struct SecurityRule: Identifiable, Sendable {
  let id: UUID
  var type: RuleType
  var value: String
  var rating: FileRating
  var description: String
}
