//
//  RealTimeScanView.swift
//  SecurityScannerApp
//
//  Created by Developer on 26.06.2026.
//

import SwiftUI

struct RealTimeScanView: View {
  @State private var isProtectionEnabled = true
  @State private var unknownAction: UnknownFileAction = .askUser
  
  private let events: [RealtimeEvent] = RealtimeEvent.mock
  
  var body: some View {
    VStack(alignment: .leading, spacing: 18) {
      header
      
      HStack(spacing: 16) {
        protectionStatusCard
        unknownBehaviorCard
      }
      
      realtimeInfoCard
      eventsTable
    }
    .padding(28)
    .background(Color(nsColor: .windowBackgroundColor))
  }
  
  private var header: some View {
    HStack {
      Text("Скан в реальном времени")
        .font(.largeTitle)
        .fontWeight(.semibold)
      
      Spacer()
      
      Toggle("RealTime Protection", isOn: $isProtectionEnabled)
        .toggleStyle(.switch)
    }
  }
  
  private var protectionStatusCard: some View {
    RealtimeCard {
      HStack(spacing: 16) {
        Image(systemName: isProtectionEnabled ? "shield.checkered" : "shield.slash")
          .font(.system(size: 40))
          .foregroundStyle(isProtectionEnabled ? .green : .secondary)
        
        VStack(alignment: .leading, spacing: 8) {
          Text(isProtectionEnabled ? "Защита активна" : "Защита выключена")
            .font(.title3)
            .fontWeight(.semibold)
          
          Text(isProtectionEnabled
               ? "Файлы проверяются при открытии и запуске"
               : "Файлы не проверяются в реальном времени")
          .foregroundStyle(.secondary)
          
          Label(
            isProtectionEnabled ? "Monitoring enabled" : "Monitoring disabled",
            systemImage: isProtectionEnabled ? "checkmark.circle.fill" : "xmark.circle"
          )
          .foregroundStyle(isProtectionEnabled ? .green : .secondary)
        }
        
        Spacer()
      }
    }
  }
  
  private var unknownBehaviorCard: some View {
    RealtimeCard {
      VStack(alignment: .leading, spacing: 14) {
        Text("Unknown файлы")
          .font(.title3)
          .fontWeight(.semibold)
        
        Text("Что делать, если файл не найден в правилах")
          .foregroundStyle(.secondary)
        
        Picker("Действие", selection: $unknownAction) {
          ForEach(UnknownFileAction.allCases) { action in
            Text(action.title).tag(action)
          }
        }
        .pickerStyle(.segmented)
      }
    }
  }
  
  private var realtimeInfoCard: some View {
    RealtimeCard {
      HStack(alignment: .top, spacing: 14) {
        Image(systemName: "info.circle")
          .font(.title2)
          .foregroundStyle(.secondary)
        
        VStack(alignment: .leading, spacing: 8) {
          Text("Логика обработки")
            .font(.headline)
          
          Text("Malicious файлы будут блокироваться. Unknown файлы будут обрабатываться согласно выбранному режиму. Trusted файлы будут разрешены.")
            .foregroundStyle(.secondary)
        }
      }
    }
  }
  
  private var eventsTable: some View {
    RealtimeCard {
      VStack(alignment: .leading, spacing: 14) {
        Text("Последние события")
          .font(.title3)
          .fontWeight(.semibold)
        
        Table(events) {
          TableColumn("Время", value: \.time)
          
          TableColumn("Файл") { event in
            Text(event.fileName)
              .lineLimit(1)
          }
          
          TableColumn("Путь") { event in
            Text(event.path)
              .lineLimit(1)
              .truncationMode(.middle)
          }
          
          TableColumn("Рейтинг") { event in
            RatingBadgeView(rating: event.rating)
          }
          .width(120)
          
          TableColumn("Действие", value: \.action)
        }
        .frame(minHeight: 300)
      }
    }
  }
}

private struct RealtimeCard<Content: View>: View {
  @ViewBuilder let content: Content
  
  var body: some View {
    content
      .padding(18)
      .frame(maxWidth: .infinity, alignment: .leading)
      .background(.regularMaterial)
      .clipShape(RoundedRectangle(cornerRadius: 14))
  }
}
