//
//  OnDemandScanView.swift
//  SecurityScannerApp
//
//  Created by Developer on 26.06.2026.
//

import SwiftUI

struct OnDemandScanView: View {
  @StateObject private var viewModel = Self.makeViewModel()
  
  @MainActor
  private static func makeViewModel() -> OnDemandScanViewModel {
    do {
      return OnDemandScanViewModel(
        ruleStore: try SQLiteRuleStore(),
        scanner: OnDemandScan()
      )
    } catch {
      return OnDemandScanViewModel(
        ruleStore: InMemoryRuleStore(),
        scanner: OnDemandScan()
      )
    }
  }
  
  var body: some View {
    VStack(alignment: .leading, spacing: 18) {
      header
      selectedFolderBlock
      
      if !viewModel.results.isEmpty {
        ScanSummaryView(results: viewModel.results)
      }
      
      if viewModel.results.isEmpty {
        EmptyScanStateView()
        
        Spacer()
      } else {
        resultsTable
      }
    }
    .padding(28)
    .background(Color(nsColor: .windowBackgroundColor))
  }
  
  private var header: some View {
    HStack {
      Text("Скан по требованию")
        .font(.largeTitle)
        .fontWeight(.semibold)
      
      Spacer()
      
      Button {
        viewModel.chooseFolder()
      } label: {
        Label("Выбрать папку", systemImage: "folder")
      }
      
      Button {
        viewModel.startScan()
      } label: {
        if viewModel.isScanning {
          ProgressView()
            .controlSize(.small)
        } else {
          Label("Начать скан", systemImage: "play.fill")
        }
      }
      .buttonStyle(.borderedProminent)
      .disabled(viewModel.selectedFolderURL == nil || viewModel.isScanning)
      
      Button {
        viewModel.clearResults()
      } label: {
        Label("Очистить", systemImage: "xmark")
      }
      .disabled(viewModel.results.isEmpty)
    }
  }
  
  private var selectedFolderBlock: some View {
    VStack(alignment: .leading, spacing: 8) {
      Text("Выбранная папка")
        .font(.headline)
      
      Text(viewModel.selectedFolderURL?.path ?? "Папка не выбрана")
        .foregroundStyle(.secondary)
        .lineLimit(1)
        .truncationMode(.middle)
      
      if let errorMessage = viewModel.errorMessage {
        Text(errorMessage)
          .foregroundStyle(.red)
          .font(.callout)
      }
    }
    .padding(16)
    .frame(maxWidth: .infinity, alignment: .leading)
    .background(.regularMaterial)
    .clipShape(RoundedRectangle(cornerRadius: 14))
  }
  
  private var resultsTable: some View {
    VStack(alignment: .leading, spacing: 12) {
      Text("Результаты")
        .font(.title3)
        .fontWeight(.semibold)
      
      Table(viewModel.results) {
        TableColumn("Файл") { result in
          Text(result.fileName)
            .lineLimit(1)
        }
        
        TableColumn("Путь") { result in
          Text(result.path)
            .lineLimit(1)
            .truncationMode(.middle)
        }
        
        TableColumn("Размер") { result in
          Text(result.formattedFileSize)
        }
        .width(100)
        
        TableColumn("SHA256") { result in
          Text(result.sha256 ?? "—")
            .lineLimit(1)
            .truncationMode(.middle)
            .font(.system(.caption, design: .monospaced))
        }
        
        TableColumn("Рейтинг") { result in
          RatingBadgeView(rating: result.rating)
        }
        .width(120)
        
        TableColumn("Совпавшее правило") { result in
          Text(result.matchedRuleValue)
            .foregroundStyle(.secondary)
            .lineLimit(1)
            .truncationMode(.middle)
        }
      }
      .frame(minHeight: 420)
      .clipShape(RoundedRectangle(cornerRadius: 14))
    }
  }
}
