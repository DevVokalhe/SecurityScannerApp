//
//  EmptyScanStateView.swift
//  SecurityScannerApp
//
//  Created by Developer on 27.06.2026.
//

import SwiftUI

struct EmptyScanStateView: View {
  var body: some View {
    VStack(spacing: 14) {
      Image(systemName: "folder.badge.questionmark")
        .font(.system(size: 48))
        .foregroundStyle(.secondary)
      
      Text("Нет результатов сканирования")
        .font(.title3)
        .fontWeight(.semibold)
      
      Text("Выберите папку и запустите сканирование")
        .foregroundStyle(.secondary)
    }
    .frame(maxWidth: .infinity, minHeight: 360)
    .background(.regularMaterial)
    .clipShape(RoundedRectangle(cornerRadius: 14))
  }
}
