//
//  RuleEditorView.swift
//  SecurityScannerApp
//
//  Created by Developer on 22.06.2026.
//

import SwiftUI

struct RuleEditorView: View {
  @Environment(\.dismiss) private var dismiss
  
  @State private var type: RuleType
  @State private var value: String
  @State private var rating: FileRating
  @State private var description: String
  
  private let ruleID: SecurityRule.ID?
  let onSave: (SecurityRule) -> Void
  
  init(rule: SecurityRule?, onSave: @escaping (SecurityRule) -> Void) {
    self.ruleID = rule?.id
    self.onSave = onSave
    
    _type = State(initialValue: rule?.type ?? .path)
    _value = State(initialValue: rule?.value ?? "")
    _rating = State(initialValue: rule?.rating ?? .unknown)
    _description = State(initialValue: rule?.description ?? "")
  }
  
  var body: some View {
    VStack(alignment: .leading, spacing: 18) {
      Text(ruleID == nil ? "Добавить правило" : "Изменить правило")
        .font(.title2)
        .fontWeight(.semibold)
      
      Picker("Тип", selection: $type) {
        ForEach(RuleType.allCases, id: \.self) { type in
          Text(type.title).tag(type)
        }
      }
      
      TextField("Значение правила", text: $value)
      
      Picker("Рейтинг", selection: $rating) {
        ForEach(FileRating.allCases, id: \.self) { rating in
          Text(rating.title).tag(rating)
        }
      }
      
      TextField("Описание", text: $description)
      
      HStack {
        Spacer()
        
        Button("Отмена") {
          dismiss()
        }
        
        Button("Сохранить") {
          let rule = SecurityRule(
            id: ruleID ?? UUID(),
            type: type,
            value: value,
            rating: rating,
            description: description
          )
          
          onSave(rule)
          dismiss()
        }
        .buttonStyle(.borderedProminent)
        .disabled(value.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
      }
    }
    .padding(24)
    .frame(width: 460)
  }
}
