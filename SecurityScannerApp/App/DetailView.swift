//
//  DetailView.swift
//  SecurityScannerApp
//
//  Created by Developer on 18.06.2026.
//

import SwiftUI

struct DetailView: View {
  let selection: SidebarItem?
  
  var body: some View {
    switch selection {
    case .dashboard:
      DashboardView()
    case .rules:
      RulesView()
    case .onDemandScan:
      OnDemandScanView()
    case .realTimeScan:
      RealTimeScanView()
    case .eventLog:
      EventLogView()
    case .settings:
      SettingsView()
    case .none:
      DashboardView()
    }
  }
}
