//
//  RulesView.swift
//  SecurityScannerApp
//
//  Created by Developer on 22.06.2026.
//

import SwiftUI

struct RulesView: View {
//  @StateObject private var viewModel = RulesViewModel(
//    store: InMemoryRuleStore()
//  )
  @StateObject private var viewModel = RulesViewModel(
    store: try! SQLiteRuleStore()
  )
  
  @State private var selectedRuleID: SecurityRule.ID?
  @State private var isRuleEditorPresented = false
  @State private var editingRule: SecurityRule?
  
  private var selectedRule: SecurityRule? {
    viewModel.rules.first { $0.id == selectedRuleID }
  }
  
  var body: some View {
    VStack(alignment: .leading, spacing: 18) {
      header
      
      Table(viewModel.filteredRules, selection: $selectedRuleID) {
        TableColumn("Тип") { rule in
          Label(rule.type.title, systemImage: rule.type.systemImage)
        }
        .width(140)
        
        TableColumn("Правило") { rule in
          Text(rule.value)
            .lineLimit(1)
            .truncationMode(.middle)
        }
        
        TableColumn("Рейтинг") { rule in
          RatingBadgeView(rating: rule.rating)
        }
        .width(120)
        
        TableColumn("Описание") { rule in
          Text(rule.description)
            .foregroundStyle(.secondary)
        }
      }
      .clipShape(RoundedRectangle(cornerRadius: 14))
    }
    .padding(28)
    .background(Color(nsColor: .windowBackgroundColor))
    .sheet(isPresented: $isRuleEditorPresented) {
      RuleEditorView(rule: editingRule) { savedRule in
        viewModel.save(savedRule)
      }
    }
  }
  
  private var header: some View {
    HStack {
      Text("Правила")
        .font(.largeTitle)
        .fontWeight(.semibold)
      
      Spacer()
      
      TextField("Поиск", text: $viewModel.searchText)
        .textFieldStyle(.roundedBorder)
        .frame(width: 260)
      
      Button {
        editingRule = nil
        isRuleEditorPresented = true
      } label: {
        Label("Добавить", systemImage: "plus")
      }
      .buttonStyle(.borderedProminent)
      
      Button {
        editingRule = selectedRule
        isRuleEditorPresented = selectedRule != nil
      } label: {
        Label("Изменить", systemImage: "pencil")
      }
      .disabled(selectedRule == nil)
      
      Button(role: .destructive) {
        deleteSelectedRule()
      } label: {
        Label("Удалить", systemImage: "trash")
      }
      .disabled(selectedRule == nil)
    }
  }
  
  private func deleteSelectedRule() {
    guard let selectedRuleID else { return }
    
    viewModel.delete(id: selectedRuleID)
    self.selectedRuleID = nil
  }
}
