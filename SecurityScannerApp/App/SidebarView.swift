//
//  SidebarView.swift
//  SecurityScannerApp
//
//  Created by Developer on 13.06.2026.
//

import SwiftUI

struct SidebarView: View {
  @Binding var selection: SidebarItem?
  
  var body: some View {
    List(SidebarItem.allCases, selection: $selection) { item in
      Label(item.title, systemImage: item.systemImage)
        .tag(item)
    }
    .listStyle(.sidebar)
  }
}

#Preview {
  SidebarView(
    selection: .constant(.dashboard)
  )
  .listStyle(.sidebar)
}
