//
//  SettingsView.swift
//  SecurityScannerApp
//
//  Created by Developer on 27.06.2026.
//

import SwiftUI

struct SettingsView: View {
  @AppStorage("launchAtLogin") private var launchAtLogin = false
  @AppStorage("showUnknownAlerts") private var showUnknownAlerts = true
  @AppStorage("deleteQuarantineFiles") private var deleteQuarantineFiles = false
  @AppStorage("selectedUnknownAction") private var selectedUnknownAction = UnknownFileAction.askUser.rawValue
  
  var body: some View {
    ScrollView {
      VStack(alignment: .leading, spacing: 18) {
        header
        
        generalSection
        realtimeSection
        databaseSection
        aboutSection
      }
      .padding(28)
    }
    .background(Color(nsColor: .windowBackgroundColor))
  }
  
  private var header: some View {
    Text("Настройки")
      .font(.largeTitle)
      .fontWeight(.semibold)
  }
  
  private var generalSection: some View {
    SettingsSection(title: "Общие", systemImage: "gearshape") {
      SettingsToggleRow(
        title: "Запускать при входе в систему",
        subtitle: "Автоматически запускать приложение после входа в macOS",
        isOn: $launchAtLogin
      )
    }
  }
  
  private var realtimeSection: some View {
    SettingsSection(title: "RealTime защита", systemImage: "shield.checkered") {
      SettingsToggleRow(
        title: "Показывать алерты для Unknown файлов",
        subtitle: "Если файл не найден в правилах — показать пользователю выбор действия",
        isOn: $showUnknownAlerts
      )
      
      Divider()
      
      VStack(alignment: .leading, spacing: 10) {
        Text("Действие для Unknown файлов")
          .font(.headline)
        
        Text("Что делать, если файл не совпал ни с одним правилом")
          .foregroundStyle(.secondary)
        
        Picker("Unknown Action", selection: $selectedUnknownAction) {
          ForEach(UnknownFileAction.allCases) { action in
            Text(action.title).tag(action.rawValue)
          }
        }
        .pickerStyle(.segmented)
        .frame(maxWidth: 420)
      }
      
      Divider()
      
      SettingsToggleRow(
        title: "Разрешить удаление файлов",
        subtitle: "Показывать кнопку удаления в алерте для подозрительных файлов",
        isOn: $deleteQuarantineFiles
      )
    }
  }
  
  private var databaseSection: some View {
    SettingsSection(title: "База правил", systemImage: "cylinder.split.1x2") {
      SettingsInfoRow(
        title: "Тип базы данных",
        value: "SQLite"
      )
      
      Divider()
      
      SettingsInfoRow(
        title: "Файл базы",
        value: "~/Library/Application Support/SecurityScannerApp/rules.sqlite"
      )
      
      Divider()
      
      HStack {
        Button {
          print("Open database folder")
        } label: {
          Label("Открыть папку базы", systemImage: "folder")
        }
        
        Button(role: .destructive) {
          print("Reset database")
        } label: {
          Label("Сбросить базу", systemImage: "trash")
        }
        
        Spacer()
      }
    }
  }
  
  private var aboutSection: some View {
    SettingsSection(title: "О приложении", systemImage: "info.circle") {
      SettingsInfoRow(
        title: "Название",
        value: "Security Scanner"
      )
      
      Divider()
      
      SettingsInfoRow(
        title: "Версия",
        value: "1.0.0"
      )
      
      Divider()
      
      SettingsInfoRow(
        title: "Режим",
        value: "MVP"
      )
    }
  }
}

private struct SettingsSection<Content: View>: View {
  let title: String
  let systemImage: String
  @ViewBuilder let content: Content
  
  var body: some View {
    VStack(alignment: .leading, spacing: 16) {
      Label(title, systemImage: systemImage)
        .font(.title3)
        .fontWeight(.semibold)
      
      VStack(alignment: .leading, spacing: 14) {
        content
      }
      .padding(18)
      .frame(maxWidth: .infinity, alignment: .leading)
      .background(.regularMaterial)
      .clipShape(RoundedRectangle(cornerRadius: 14))
    }
  }
}

private struct SettingsToggleRow: View {
  let title: String
  let subtitle: String
  @Binding var isOn: Bool
  
  var body: some View {
    HStack(alignment: .top) {
      VStack(alignment: .leading, spacing: 5) {
        Text(title)
          .font(.headline)
        
        Text(subtitle)
          .foregroundStyle(.secondary)
      }
      
      Spacer()
      
      Toggle("", isOn: $isOn)
        .toggleStyle(.switch)
    }
  }
}

private struct SettingsInfoRow: View {
  let title: String
  let value: String
  
  var body: some View {
    HStack(alignment: .top) {
      Text(title)
        .font(.headline)
      
      Spacer()
      
      Text(value)
        .foregroundStyle(.secondary)
        .multilineTextAlignment(.trailing)
    }
  }
}
