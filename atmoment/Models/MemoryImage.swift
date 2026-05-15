//
//  MemoryImage.swift
//  atmoment
//
//  Created by Naufal Fatihul Ihsan on 10/05/26.
//

import Foundation
import GRDB

// Codable includes Decodable and Encodable
struct MemoryImage: Codable, FetchableRecord, PersistableRecord {
    var id: String
    var title: String
    var note: String
    var originalPath: String
    var thumbnailPath: String
    var createdAt: Date
    var updatedAt: Date
    
    static let databaseTableName = "memory_image"
    
    init(title: String, originalPath: String, thumbnailPath: String = "") {
        self.id = UUID().uuidString
        self.title = title
        self.note = ""
        self.originalPath = originalPath
        self.thumbnailPath = thumbnailPath
        self.createdAt = Date()
        self.updatedAt = Date()
    }
}
