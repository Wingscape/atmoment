//
//  DatabaseManager.swift
//  atmoment
//
//  Created by Naufal Fatihul Ihsan on 11/05/26.
//

import SwiftUI
import GRDB

enum DatabaseError: Error, LocalizedError {
    case notInitialized
    
    var errorDescription: String? {
        switch self {
        case .notInitialized: return "Database not initialized"
        }
    }
}

struct DatabaseManager {
    static let shared = DatabaseManager()
    let db: DatabaseQueue?
    let setupError: Error?
    
    private static func migrate(_ db: inout DatabaseQueue) throws {
        var migrator = DatabaseMigrator()
        
        migrator.registerMigration("v1") { db in
            try db.create(table: "memory_image") { body in
                body.column("id", .text).primaryKey()
                body.column("title", .text).notNull()
                body.column("note", .text).notNull().defaults(to: "")
                body.column("original_path", .text).notNull()
                body.column("thumbnail_path", .text).notNull().defaults(to: "")
                body.column("created_at", .double).notNull()
                body.column("updated_at", .double).notNull()
            }
        }
        
        try migrator.migrate(db)
    }
    
    init() {
        do {
            let path = FileManager.default
                .urls(for: .documentDirectory, in: .userDomainMask)[0]
                .appendingPathComponent("memories.db")
            
            var db = try DatabaseQueue(path: path.path)
            try DatabaseManager.migrate(&db)
            
            self.db = db
            self.setupError = nil
        } catch {
            self.db = nil
            self.setupError = error
        }
    }
    
    private func database() throws -> DatabaseQueue {
        guard let db else { throw setupError ?? DatabaseError.notInitialized }
        return db
    }
    
    func insert(_ image: MemoryImage) throws {
        try database().write { db in
            try image.insert(db)
        }
    }
    
    func fetchAll() throws -> [MemoryImage] {
        try database().read { db in
            try MemoryImage
                .order(Column("created_at").desc)
                .fetchAll(db)
        }
    }
    
    func fetch(id: String) throws -> MemoryImage? {
        try database().read { db in
            try MemoryImage.fetchOne(db, key: id)
        }
    }
    
    func updateNote(id: String, note: String) throws {
        try database().write { db in
            try db.execute (
                sql: "UPDATE memory_image SET note = ?, updated_at = ? WHERE id = ?",
                arguments: [note, Date().timeIntervalSince1970, id]
            )
        }
    }
    
    func delete(id: String) throws {
        try database().write { db in
            try db.execute(
                sql: "DELETE FROM memory_image WHERE id = ?",
                arguments: [id]
            )
        }
    }
    
    func deleteAll(ids: [String]) throws {
        try database().write { db in
            for id in ids {
                try db.execute(
                    sql: "DELETE FROM memory_image WHERE id = ?",
                    arguments: [id]
                )
            }
        }
    }
}
