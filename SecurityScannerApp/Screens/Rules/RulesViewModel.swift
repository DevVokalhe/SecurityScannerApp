//
//  RulesViewModel.swift
//  SecurityScannerApp
//
//  Created by Developer on 23.06.2026.
//

import Foundation
import Combine

@MainActor
final class RulesViewModel: ObservableObject {
  @Published private(set) var rules: [SecurityRule] = []
  @Published var searchText = ""
  
  private let store: RuleStore
  
  init(store: RuleStore) {
    self.store = store
    loadRules()
  }
  
  var filteredRules: [SecurityRule] {
    guard !searchText.isEmpty else { return rules }
    
    return rules.filter {
      $0.value.localizedCaseInsensitiveContains(searchText) ||
      $0.description.localizedCaseInsensitiveContains(searchText) ||
      $0.type.title.localizedCaseInsensitiveContains(searchText) ||
      $0.rating.title.localizedCaseInsensitiveContains(searchText)
    }
  }
  
  func loadRules() {
    do {
      rules = try store.fetchRules()
    } catch {
      print(error)
    }
  }
  
  func save(_ rule: SecurityRule) {
    do {
      try store.saveRule(rule)
      loadRules()
    } catch {
      print(error)
    }
  }
  
  func delete(id: SecurityRule.ID) {
    do {
      try store.deleteRule(id: id)
      loadRules()
    } catch {
      print(error)
    }
  }
}
