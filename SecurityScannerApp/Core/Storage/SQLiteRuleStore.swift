//
//  SQLiteRuleStore.swift
//  SecurityScannerApp
//
//  Created by Developer on 23.06.2026.
//

import Foundation
import SQLite3

final class SQLiteRuleStore: RuleStore {
  private let db: OpaquePointer?
  
  init() throws {
    let url = try Self.databaseURL()
    
    var db: OpaquePointer?
    if sqlite3_open(url.path, &db) != SQLITE_OK {
      throw SQLiteRuleStoreError.openFailed
    }
    
    self.db = db
    try createTables()
  }
  
  deinit {
    sqlite3_close(db)
  }
  
  func fetchRules() throws -> [SecurityRule] {
    let sql = """
        SELECT id, type, value, rating, description
        FROM rules
        ORDER BY created_at DESC;
        """
    
    var statement: OpaquePointer?
    guard sqlite3_prepare_v2(db, sql, -1, &statement, nil) == SQLITE_OK else {
      throw SQLiteRuleStoreError.prepareFailed
    }
    
    defer {
      sqlite3_finalize(statement)
    }
    
    var rules: [SecurityRule] = SecurityRule.mock//[]
    
    while sqlite3_step(statement) == SQLITE_ROW {
      guard
        let idCString = sqlite3_column_text(statement, 0),
        let typeCString = sqlite3_column_text(statement, 1),
        let valueCString = sqlite3_column_text(statement, 2),
        let ratingCString = sqlite3_column_text(statement, 3),
        let descriptionCString = sqlite3_column_text(statement, 4)
      else {
        continue
      }
      
      let idString = String(cString: idCString)
      let typeString = String(cString: typeCString)
      let value = String(cString: valueCString)
      let ratingString = String(cString: ratingCString)
      let description = String(cString: descriptionCString)
      
      guard
        let id = UUID(uuidString: idString),
        let type = RuleType(rawValue: typeString),
        let rating = FileRating(rawValue: ratingString)
      else {
        continue
      }
      
      rules.append(
        SecurityRule(
          id: id,
          type: type,
          value: value,
          rating: rating,
          description: description
        )
      )
    }
    
    return rules
  }
  
  func saveRule(_ rule: SecurityRule) throws {
    let sql = """
        INSERT INTO rules (id, type, value, rating, description, created_at)
        VALUES (?, ?, ?, ?, ?, ?)
        ON CONFLICT(id) DO UPDATE SET
            type = excluded.type,
            value = excluded.value,
            rating = excluded.rating,
            description = excluded.description;
        """
    
    var statement: OpaquePointer?
    guard sqlite3_prepare_v2(db, sql, -1, &statement, nil) == SQLITE_OK else {
      throw SQLiteRuleStoreError.prepareFailed
    }
    
    defer {
      sqlite3_finalize(statement)
    }
    
    sqlite3_bind_text(statement, 1, rule.id.uuidString, -1, SQLITE_TRANSIENT)
    sqlite3_bind_text(statement, 2, rule.type.rawValue, -1, SQLITE_TRANSIENT)
    sqlite3_bind_text(statement, 3, rule.value, -1, SQLITE_TRANSIENT)
    sqlite3_bind_text(statement, 4, rule.rating.rawValue, -1, SQLITE_TRANSIENT)
    sqlite3_bind_text(statement, 5, rule.description, -1, SQLITE_TRANSIENT)
    sqlite3_bind_double(statement, 6, Date().timeIntervalSince1970)
    
    guard sqlite3_step(statement) == SQLITE_DONE else {
      throw SQLiteRuleStoreError.saveFailed
    }
  }
  
  func deleteRule(id: SecurityRule.ID) throws {
    let sql = "DELETE FROM rules WHERE id = ?;"
    
    var statement: OpaquePointer?
    guard sqlite3_prepare_v2(db, sql, -1, &statement, nil) == SQLITE_OK else {
      throw SQLiteRuleStoreError.prepareFailed
    }
    
    defer {
      sqlite3_finalize(statement)
    }
    
    sqlite3_bind_text(statement, 1, id.uuidString, -1, SQLITE_TRANSIENT)
    
    guard sqlite3_step(statement) == SQLITE_DONE else {
      throw SQLiteRuleStoreError.deleteFailed
    }
  }
  
  private func createTables() throws {
    let sql = """
        CREATE TABLE IF NOT EXISTS rules (
            id TEXT PRIMARY KEY,
            type TEXT NOT NULL,
            value TEXT NOT NULL,
            rating TEXT NOT NULL,
            description TEXT NOT NULL,
            created_at REAL NOT NULL
        );
        """
    
    guard sqlite3_exec(db, sql, nil, nil, nil) == SQLITE_OK else {
      throw SQLiteRuleStoreError.createTableFailed
    }
  }
  
  private static func databaseURL() throws -> URL {
    let folderURL = try FileManager.default.url(
      for: .applicationSupportDirectory,
      in: .userDomainMask,
      appropriateFor: nil,
      create: true
    )
      .appendingPathComponent("SecurityScannerApp", isDirectory: true)
    
    try FileManager.default.createDirectory(
      at: folderURL,
      withIntermediateDirectories: true
    )
    
    return folderURL.appendingPathComponent("rules.sqlite")
  }
}

enum SQLiteRuleStoreError: Error {
  case openFailed
  case prepareFailed
  case createTableFailed
  case saveFailed
  case deleteFailed
}

private let SQLITE_TRANSIENT = unsafeBitCast(-1, to: sqlite3_destructor_type.self)
