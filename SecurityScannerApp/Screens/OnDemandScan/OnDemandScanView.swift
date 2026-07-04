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
      
      if let progress = viewModel.progress {
        ScanProgressView(
          progress: progress,
          isScanning: viewModel.isScanning
        )
      }
      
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
      
      if viewModel.isScanning {
        Button {
          if viewModel.isPaused {
            viewModel.resumeScan()
          } else {
            viewModel.pauseScan()
          }
        } label: {
          Label(
            viewModel.isPaused ? "Продолжить" : "Пауза",
            systemImage: viewModel.isPaused ? "play.fill" : "pause.fill"
          )
        }
        .buttonStyle(.borderedProminent)
        
        Button {
          viewModel.cancelScan()
        } label: {
          Label("Отмена", systemImage: "xmark")
        }
      } else {
        Button {
          viewModel.startScan()
        } label: {
          Label("Начать скан", systemImage: "play.fill")
        }
        .buttonStyle(.borderedProminent)
        .disabled(viewModel.selectedFolderURL == nil)
        
        Button {
          viewModel.clearResults()
        } label: {
          Label("Очистить", systemImage: "xmark")
        }
        .disabled(viewModel.results.isEmpty)
      }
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
      
      Table(
        viewModel.sortedResults,
        sortOrder: $viewModel.sortOrder
      ) {
        TableColumn("Файл", value: \.fileName) { result in
          Text(result.fileName)
            .lineLimit(1)
        }
        
        TableColumn("Путь", value: \.path) { result in
          Text(result.path)
            .lineLimit(1)
            .truncationMode(.middle)
        }
        
        TableColumn("Размер", value: \.fileSizeValue) { result in
          Text(result.formattedFileSize)
        }
        .width(100)
        
        TableColumn("SHA256", value: \.sha256Text) { result in
          Text(result.sha256 ?? "—")
            .lineLimit(1)
            .truncationMode(.middle)
            .font(.system(.caption, design: .monospaced))
        }
        
        TableColumn("Рейтинг", value: \.ratingSortValue) { result in
          RatingBadgeView(rating: result.rating)
        }
        .width(120)
        
        TableColumn("Совпавшее правило", value: \.matchedRuleValue) { result in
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
