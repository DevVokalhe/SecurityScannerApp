//
//  SecurityLogEvent+Mock.swift
//  SecurityScannerApp
//
//  Created by Developer on 26.06.2026.
//

extension SecurityLogEvent {
  static let mock: [SecurityLogEvent] = [
    SecurityLogEvent(
      time: "Сегодня, 13:42:18",
      source: "RealTime",
      title: "Файл заблокирован",
      path: "/tmp/malware.bin",
      rating: .malicious,
      action: "Blocked"
    ),
    SecurityLogEvent(
      time: "Сегодня, 13:40:02",
      source: "OnDemand",
      title: "Найден неизвестный файл",
      path: "/Users/victor/Downloads/Installer.dmg",
      rating: .unknown,
      action: "Reported"
    ),
    SecurityLogEvent(
      time: "Сегодня, 13:38:41",
      source: "RealTime",
      title: "Файл разрешен",
      path: "/Applications/Visual Studio Code.app",
      rating: .trusted,
      action: "Allowed"
    ),
    SecurityLogEvent(
      time: "Сегодня, 13:35:17",
      source: "Rules",
      title: "Добавлено правило",
      path: "/Users/*/Downloads/*.dmg",
      rating: .unknown,
      action: "Created"
    )
  ]
}
