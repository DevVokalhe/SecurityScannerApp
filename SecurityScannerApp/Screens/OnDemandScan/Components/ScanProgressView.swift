//
//  ScanProgressView.swift
//  SecurityScannerApp
//
//  Created by Developer on 04.07.2026.
//

import SwiftUI

struct ScanProgressView: View {
  let progress: ScanProgress
  let isScanning: Bool
  
  var body: some View {
    VStack(alignment: .leading, spacing: 10) {
      HStack {
        Text(isScanning ? "Сканирование..." : "Сканирование завершено")
          .font(.headline)
        
        Spacer()
        
        Text("\(progress.scannedFiles) / \(progress.totalFiles) файлов")
          .foregroundStyle(.secondary)
      }
      
      ProgressView(value: progress.fraction)
        .progressViewStyle(.linear)
      
      Text(progress.currentFolder)
        .font(.callout)
        .foregroundStyle(.secondary)
        .lineLimit(1)
        .truncationMode(.middle)
    }
    .padding(16)
    .background(.regularMaterial)
    .clipShape(RoundedRectangle(cornerRadius: 14))
  }
}
