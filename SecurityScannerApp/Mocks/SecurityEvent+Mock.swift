//
//  SecurityEvent+Mock.swift
//  SecurityScannerApp
//
//  Created by Developer on 27.06.2026.
//

extension SecurityEvent {
  static let mock = [
    SecurityEvent(
      time: "Сегодня, 12:42:18",
      title: "Файл заблокирован",
      path: "/Users/test/Downloads/evil.exe",
      rating: .malicious
    ),
    SecurityEvent(
      time: "Сегодня, 12:41:03",
      title: "Неизвестный файл открыт",
      path: "/Users/test/Downloads/unknown.app",
      rating: .unknown
    ),
    SecurityEvent(
      time: "Сегодня, 12:40:11",
      title: "Файл разрешен",
      path: "/Applications/Visual Studio Code.app",
      rating: .trusted
    ),
    SecurityEvent(
      time: "Сегодня, 12:39:55",
      title: "Файл разрешен",
      path: "/usr/bin/ls",
      rating: .trusted
    )
  ]
}
