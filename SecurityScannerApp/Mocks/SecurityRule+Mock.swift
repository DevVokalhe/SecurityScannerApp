//
//  SecurityRule+Mock.swift
//  SecurityScannerApp
//
//  Created by Developer on 25.06.2026.
//

import Foundation

extension SecurityRule {
  static let mock: [SecurityRule] = [
    SecurityRule(
        id: UUID(),
        type: .path,
        value: "/tmp/*",
        rating: .malicious,
        description: "Временные подозрительные файлы"
    ),
    SecurityRule(
      id: UUID(),
      type: .path,
      value: "/System/Library/*",
      rating: .trusted,
      description: "Системные файлы macOS"
    ),
    SecurityRule(
      id: UUID(),
      type: .path,
      value: "/Applications/Adobe/*",
      rating: .trusted,
      description: "Приложения Adobe"
    ),
    SecurityRule(
      id: UUID(),
      type: .signature,
      value: "Identified Developers: Microsoft Corporation",
      rating: .trusted,
      description: "Приложения Microsoft"
    ),
    SecurityRule(
      id: UUID(),
      type: .hash,
      value: "3a6eb0790f39ac87c94f3856b2dd2c5d...",
      rating: .malicious,
      description: "Известный вредоносный файл"
    ),
    SecurityRule(
      id: UUID(),
      type: .path,
      value: "*/Downloads/*.dmg",
      rating: .unknown,
      description: "DMG из Downloads"
    ),
    SecurityRule(
      id: UUID(),
      type: .hash,
      value: "3a6eb0790f39ac87c94f3856b2dd2c5d110e6811602261a9a923d3bb23adc8b7",
      rating: .malicious,
      description: "Known malicious SHA256"
    )
  ]
}
