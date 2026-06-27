//
//  DashboardView.swift
//  SecurityScannerApp
//
//  Created by Developer on 18.06.2026.
//

import SwiftUI

struct DashboardView: View {
  private let events: [SecurityEvent] = SecurityEvent.mock
  
  var body: some View {
    ScrollView {
      VStack(alignment: .leading, spacing: 20) {
        Text("Панель управления")
          .font(.largeTitle)
          .fontWeight(.semibold)
        
        HStack(spacing: 16) {
          StatsCardView(
            title: "Всего правил",
            value: "15 672",
            systemImage: "doc.text",
            footer: {
              HStack {
                RatingStatView(title: "Trusted", value: "6 342", color: .green)
                Divider()
                RatingStatView(title: "Unknown", value: "7 891", color: .yellow)
                Divider()
                RatingStatView(title: "Malicious", value: "1 439", color: .red)
              }
            }
          )
          
          ActionCardView(
            title: "Скан по требованию",
            subtitle: "Проверка файлов и папок на основе текущих правил",
            systemImage: "magnifyingglass",
            buttonTitle: "Начать сканирование"
          )
          
          ProtectionCardView()
        }
        
        RecentEventsView(events: events)
      }
      .padding(28)
    }
    .background(Color(nsColor: .windowBackgroundColor))
  }
}

private struct StatsCardView<Footer: View>: View {
  let title: String
  let value: String
  let systemImage: String
  @ViewBuilder let footer: Footer
  
  var body: some View {
    DashboardCard {
      VStack(alignment: .leading, spacing: 18) {
        HStack(spacing: 14) {
          Image(systemName: systemImage)
            .font(.system(size: 32))
            .foregroundStyle(.secondary)
          
          VStack(alignment: .leading, spacing: 4) {
            Text(value)
              .font(.title)
              .fontWeight(.semibold)
            
            Text(title)
              .foregroundStyle(.secondary)
          }
        }
        
        footer
      }
    }
  }
}

private struct ActionCardView: View {
  let title: String
  let subtitle: String
  let systemImage: String
  let buttonTitle: String
  
  var body: some View {
    DashboardCard {
      HStack(alignment: .top, spacing: 16) {
        Image(systemName: systemImage)
          .font(.system(size: 34))
          .foregroundStyle(.secondary)
        
        VStack(alignment: .leading, spacing: 12) {
          Text(title)
            .font(.headline)
          
          Text(subtitle)
            .font(.subheadline)
            .foregroundStyle(.secondary)
            .fixedSize(horizontal: false, vertical: true)
          
          Button(buttonTitle) {
            print("Start scan")
          }
          .buttonStyle(.borderedProminent)
        }
      }
    }
  }
}

private struct ProtectionCardView: View {
  var body: some View {
    DashboardCard {
      HStack(alignment: .top, spacing: 16) {
        Image(systemName: "shield.checkered")
          .font(.system(size: 36))
          .foregroundStyle(.green)
        
        VStack(alignment: .leading, spacing: 12) {
          Text("RealTime сканирование")
            .font(.headline)
          
          Text("Постоянная проверка файлов при открытии и запуске")
            .font(.subheadline)
            .foregroundStyle(.secondary)
          
          Label("Активно", systemImage: "checkmark.circle.fill")
            .font(.subheadline)
            .foregroundStyle(.green)
        }
      }
    }
  }
}

private struct RecentEventsView: View {
  let events: [SecurityEvent]
  
  var body: some View {
    DashboardCard {
      VStack(alignment: .leading, spacing: 16) {
        Text("Последние события")
          .font(.title3)
          .fontWeight(.semibold)
        
        Table(events) {
          TableColumn("Время", value: \.time)
          TableColumn("Событие", value: \.title)
          TableColumn("Путь", value: \.path)
          
          TableColumn("Рейтинг") { event in
            RatingBadgeView(rating: event.rating)
          }
          .width(120)
        }
        .frame(minHeight: 260)
      }
    }
  }
}

private struct DashboardCard<Content: View>: View {
  @ViewBuilder let content: Content
  
  var body: some View {
    content
      .padding(18)
      .frame(maxWidth: .infinity, alignment: .leading)
      .background(.regularMaterial)
      .clipShape(RoundedRectangle(cornerRadius: 14))
      .overlay {
        RoundedRectangle(cornerRadius: 14)
          .stroke(.white.opacity(0.08))
      }
  }
}

private struct RatingStatView: View {
  let title: String
  let value: String
  let color: Color
  
  var body: some View {
    VStack(alignment: .leading, spacing: 4) {
      Text(value)
        .font(.headline)
        .foregroundStyle(color)
      
      Text(title)
        .font(.caption)
        .foregroundStyle(.secondary)
    }
    .frame(maxWidth: .infinity, alignment: .leading)
  }
}

#Preview {
  DashboardView()
    .frame(width: 1000, height: 700)
}
