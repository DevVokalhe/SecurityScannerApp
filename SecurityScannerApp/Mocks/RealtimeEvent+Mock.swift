//
//  RealtimeEvent+Mock.swift
//  SecurityScannerApp
//
//  Created by Developer on 27.06.2026.
//

extension RealtimeEvent {
  static let mock: [RealtimeEvent] = [
    RealtimeEvent(
      time: "12:42:18",
      fileName: "Installer.dmg",
      path: "/Users/victor/Downloads/Installer.dmg",
      rating: .unknown,
      action: "User decision required"
    ),
    RealtimeEvent(
      time: "12:40:03",
      fileName: "malware.bin",
      path: "/tmp/malware.bin",
      rating: .malicious,
      action: "Blocked"
    ),
    RealtimeEvent(
      time: "12:38:51",
      fileName: "Code.app",
      path: "/Applications/Visual Studio Code.app",
      rating: .trusted,
      action: "Allowed"
    )
  ]
}
