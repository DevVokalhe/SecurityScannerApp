//
//  ScanSummaryView.swift
//  SecurityScannerApp
//
//  Created by Developer on 26.06.2026.
//

import SwiftUI

struct ScanSummaryView: View {
  let results: [ScanResult]
  
  private var trustedCount: Int {
    results.filter { $0.rating == .trusted }.count
  }
  
  private var unknownCount: Int {
    results.filter { $0.rating == .unknown }.count
  }
  
  private var maliciousCount: Int {
    results.filter { $0.rating == .malicious }.count
  }
  
  var body: some View {
    HStack(spacing: 16) {
      SummaryCard(
        title: "Всего файлов",
        value: "\(results.count)",
        systemImage: "doc"
      )
      
      SummaryCard(
        title: "Trusted",
        value: "\(trustedCount)",
        systemImage: "checkmark.shield"
      )
      
      SummaryCard(
        title: "Unknown",
        value: "\(unknownCount)",
        systemImage: "questionmark.circle"
      )
      
      SummaryCard(
        title: "Malicious",
        value: "\(maliciousCount)",
        systemImage: "exclamationmark.triangle"
      )
    }
  }
}

private struct SummaryCard: View {
  let title: String
  let value: String
  let systemImage: String
  
  var body: some View {
    HStack(spacing: 14) {
      Image(systemName: systemImage)
        .font(.system(size: 28))
        .foregroundStyle(.secondary)
      
      VStack(alignment: .leading, spacing: 4) {
        Text(value)
          .font(.title2)
          .fontWeight(.semibold)
        
        Text(title)
          .font(.callout)
          .foregroundStyle(.secondary)
      }
      
      Spacer()
    }
    .padding(16)
    .frame(maxWidth: .infinity)
    .background(.regularMaterial)
    .clipShape(RoundedRectangle(cornerRadius: 14))
  }
}
