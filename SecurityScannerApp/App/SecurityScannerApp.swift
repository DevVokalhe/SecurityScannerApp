//
//  SecurityScannerApp.swift
//  SecurityScannerApp
//
//  Created by Developer on 13.06.2026.
//

import SwiftUI

@main
struct SecurityScannerApp: App {
    var body: some Scene {
      WindowGroup {
        ContentView() // ваш корневой view
      }
      .defaultSize(width: 900, height: 700) // стартовый размер окна
      .windowResizability(.contentSize)     // размер окна следует контенту
    }
}
