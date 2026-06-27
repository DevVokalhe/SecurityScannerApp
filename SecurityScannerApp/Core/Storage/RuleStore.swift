//
//  RuleStore.swift
//  SecurityScannerApp
//
//  Created by Developer on 23.06.2026.
//

import Foundation

protocol RuleStore {
  func fetchRules() throws -> [SecurityRule]
  func saveRule(_ rule: SecurityRule) throws
  func deleteRule(id: SecurityRule.ID) throws
}
