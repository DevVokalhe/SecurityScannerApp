//
//  UnknownFileAction.swift
//  SecurityScannerApp
//
//  Created by Developer on 26.06.2026.
//

enum UnknownFileAction: String, CaseIterable, Identifiable {
  case askUser
  case ignore
  case delete
  
  var id: Self { self }
  
  var title: String {
    switch self {
    case .askUser: "Спросить"
    case .ignore: "Игнорировать"
    case .delete: "Удалить"
    }
  }
}
