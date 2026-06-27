//
//  ContentView.swift
//  SecurityScannerApp
//
//  Created by Developer on 13.06.2026.
//

import SwiftUI

struct ContentView: View {
  @State private var selection: SidebarItem? = .dashboard
  
  var body: some View {
    NavigationSplitView {
      SidebarView(selection: $selection)
    } detail: {
      DetailView(selection: selection)
    }
  }
}

#Preview {
  ContentView()
}
