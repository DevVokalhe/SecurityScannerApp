//
//  RuleMatcher.swift
//  SecurityScannerApp
//
//  Created by Developer on 24.06.2026.
//

import Foundation
import Darwin

final class RuleMatcher {
  func match(fileURL: URL, rules: [SecurityRule]) -> RuleMatchResult {
    let path = fileURL.path
    
    for rule in rules {
      switch rule.type {
      case .path:
        if matchesPath(path, pattern: rule.value) {
          return RuleMatchResult(
            rating: rule.rating,
            matchedRule: rule
          )
        }
      case .hash:
        if matchesHash(fileURL: fileURL, expectedHash: rule.value) {
          return RuleMatchResult(
            rating: rule.rating,
            matchedRule: rule
          )
        }
      case .signature:
        continue
      }
    }
    
    return .unknown
  }
  
  private func matchesPath(_ path: String, pattern: String) -> Bool {
    fnmatch(pattern, path, 0) == 0
  }
  
  private func matchesHash(fileURL: URL, expectedHash: String) -> Bool {
    guard let actualHash = try? FileHasher.sha256(for: fileURL)
    else { return false }
    
    return actualHash.lowercased() == expectedHash.lowercased()
  }
}


//let matcher = RuleMatcher()
//
//let result = matcher.match(
//    fileURL: URL(fileURLWithPath: "/Applications/Visual Studio Code.app"),
//    rules: rules
//)
//
//print(result.rating.title)
//print(result.matchedRule?.value ?? "No matched rule")
