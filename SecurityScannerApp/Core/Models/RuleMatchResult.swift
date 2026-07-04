//
//  RuleMatchResult.swift
//  SecurityScannerApp
//
//  Created by Developer on 25.06.2026.
//

import Foundation

struct RuleMatchResult: Sendable {
  let rating: FileRating
  let matchedRule: SecurityRule?
  
  nonisolated static let unknown = RuleMatchResult(
    rating: .unknown,
    matchedRule: nil
  )
}
