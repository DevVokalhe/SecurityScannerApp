//
//  InMemoryRuleStore.swift
//  SecurityScannerApp
//
//  Created by Developer on 23.06.2026.
//

import Foundation

final class InMemoryRuleStore: RuleStore {
  private var rules: [SecurityRule] = SecurityRule.mock
  
  func fetchRules() throws -> [SecurityRule] {
    rules
  }
  
  func saveRule(_ rule: SecurityRule) throws {
    if let index = rules.firstIndex(where: { $0.id == rule.id }) {
      rules[index] = rule
    } else {
      rules.append(rule)
    }
  }
  
  func deleteRule(id: SecurityRule.ID) throws {
    rules.removeAll { $0.id == id }
  }
}
