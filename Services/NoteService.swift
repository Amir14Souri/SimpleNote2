import Foundation

enum NoteError: Error {
    case invalidData
    case networkError
    case unknown
}

class NoteService {
    static let shared = NoteService()
    private let baseURL = "YOUR_BACKEND_URL"
    private var authToken: String {
        // Get token from UserDefaults or Keychain
        UserDefaults.standard.string(forKey: "authToken") ?? ""
    }
    
    private init() {}
    
    func fetchNotes() async throws -> [Note] {
        guard let url = URL(string: "\(baseURL)/notes") else {
            throw NoteError.invalidData
        }
        
        var request = URLRequest(url: url)
        request.setValue("Bearer \(authToken)", forHTTPHeaderField: "Authorization")
        
        let (data, response) = try await URLSession.shared.data(for: request)
        
        guard let httpResponse = response as? HTTPURLResponse,
              httpResponse.statusCode == 200 else {
            throw NoteError.networkError
        }
        
        return try JSONDecoder().decode([Note].self, from: data)
    }
    
    func addNote(title: String, content: String) async throws -> Note {
        guard let url = URL(string: "\(baseURL)/notes") else {
            throw NoteError.invalidData
        }
        
        let noteData = ["title": title, "content": content]
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue("Bearer \(authToken)", forHTTPHeaderField: "Authorization")
        request.httpBody = try? JSONEncoder().encode(noteData)
        
        let (data, response) = try await URLSession.shared.data(for: request)
        
        guard let httpResponse = response as? HTTPURLResponse,
              httpResponse.statusCode == 201 else {
            throw NoteError.networkError
        }
        
        return try JSONDecoder().decode(Note.self, from: data)
    }
    
    func updateNote(_ note: Note) async throws {
        guard let url = URL(string: "\(baseURL)/notes/\(note.id)") else {
            throw NoteError.invalidData
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "PUT"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue("Bearer \(authToken)", forHTTPHeaderField: "Authorization")
        request.httpBody = try? JSONEncoder().encode(note)
        
        let (_, response) = try await URLSession.shared.data(for: request)
        
        guard let httpResponse = response as? HTTPURLResponse,
              httpResponse.statusCode == 200 else {
            throw NoteError.networkError
        }
    }
    
    func deleteNote(id: String) async throws {
        guard let url = URL(string: "\(baseURL)/notes/\(id)") else {
            throw NoteError.invalidData
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "DELETE"
        request.setValue("Bearer \(authToken)", forHTTPHeaderField: "Authorization")
        
        let (_, response) = try await URLSession.shared.data(for: request)
        
        guard let httpResponse = response as? HTTPURLResponse,
              httpResponse.statusCode == 200 else {
            throw NoteError.networkError
        }
    }
}
