//
//  SidebarItem.swift
//  SecurityScannerApp
//
//  Created by Developer on 13.06.2026.
//

import Foundation

enum SidebarItem: String, CaseIterable, Identifiable {
  case dashboard
  case rules
  case onDemandScan
  case realTimeScan
  case eventLog
  case settings
  
  var id: Self { self }
  
  var title: String {
    switch self {
    case .dashboard: "Панель управления"
    case .rules: "Правила"
    case .onDemandScan: "Скан по требованию"
    case .realTimeScan: "Скан в реальном времени"
    case .eventLog: "Журнал событий"
    case .settings: "Настройки"
    }
  }
  
  var systemImage: String {
    switch self {
    case .dashboard: "shield.checkered"
    case .rules: "puzzlepiece.extension"
    case .onDemandScan: "magnifyingglass"
    case .realTimeScan: "dot.radiowaves.left.and.right"
    case .eventLog: "list.bullet.rectangle"
    case .settings: "gearshape"
    }
  }
}
