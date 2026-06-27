//
//  RuleMatchResult.swift
//  SecurityScannerApp
//
//  Created by Developer on 25.06.2026.
//

import Foundation

struct RuleMatchResult {
  let rating: FileRating
  let matchedRule: SecurityRule?
  
  static let unknown = RuleMatchResult(
    rating: .unknown,
    matchedRule: nil
  )
}
