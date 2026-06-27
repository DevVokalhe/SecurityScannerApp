//
//  EventLogView.swift
//  SecurityScannerApp
//
//  Created by Developer on 26.06.2026.
//

import SwiftUI

struct EventLogView: View {
  @State private var searchText = ""
  @State private var selectedRating: FileRating?
  
  private let events: [SecurityLogEvent] = SecurityLogEvent.mock
  
  private var filteredEvents: [SecurityLogEvent] {
    events.filter { event in
      let matchesSearch = searchText.isEmpty ||
      event.title.localizedCaseInsensitiveContains(searchText) ||
      event.path.localizedCaseInsensitiveContains(searchText) ||
      event.action.localizedCaseInsensitiveContains(searchText)
      
      let matchesRating = selectedRating == nil || event.rating == selectedRating
      
      return matchesSearch && matchesRating
    }
  }
  
  var body: some View {
    VStack(alignment: .leading, spacing: 18) {
      header
      filters
      eventsTable
    }
    .padding(28)
    .background(Color(nsColor: .windowBackgroundColor))
  }
  
  private var header: some View {
    HStack {
      Text("Журнал событий")
        .font(.largeTitle)
        .fontWeight(.semibold)
      
      Spacer()
      
      Button {
        print("Export logs")
      } label: {
        Label("Экспорт", systemImage: "square.and.arrow.up")
      }
      
      Button(role: .destructive) {
        print("Clear logs")
      } label: {
        Label("Очистить", systemImage: "trash")
      }
    }
  }
  
  private var filters: some View {
    HStack {
      TextField("Поиск по событиям", text: $searchText)
        .textFieldStyle(.roundedBorder)
        .frame(width: 320)
      
      Picker("Рейтинг", selection: $selectedRating) {
        Text("Все").tag(FileRating?.none)
        
        ForEach(FileRating.allCases, id: \.self) { rating in
          Text(rating.title).tag(Optional(rating))
        }
      }
      .pickerStyle(.segmented)
      .frame(width: 360)
      
      Spacer()
      
      Text("\(filteredEvents.count) событий")
        .foregroundStyle(.secondary)
    }
    .padding(16)
    .background(.regularMaterial)
    .clipShape(RoundedRectangle(cornerRadius: 14))
  }
  
  private var eventsTable: some View {
    Table(filteredEvents) {
      TableColumn("Время", value: \.time)
        .width(150)
      
      TableColumn("Источник", value: \.source)
        .width(140)
      
      TableColumn("Событие") { event in
        Text(event.title)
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
        .width(140)
    }
    .clipShape(RoundedRectangle(cornerRadius: 14))
  }
}
