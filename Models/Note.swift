import Foundation

struct Note: Identifiable, Codable {
    var id: String
    var title: String
    var content: String
    var createdAt: Date
    
    init(id: String = UUID().uuidString, title: String, content: String, createdAt: Date = Date()) {
        self.id = id
        self.title = title
        self.content = content
        self.createdAt = createdAt
    }
}
