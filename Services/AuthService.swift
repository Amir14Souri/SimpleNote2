import Foundation

enum AuthError: Error {
    case invalidCredentials
    case networkError
    case unknown
}

class AuthService {
    static let shared = AuthService()
    private init() {}
    
    func login(username: String, password: String) async throws -> User {
        guard let url = URL(string: "YOUR_BACKEND_URL/auth/login") else {
            throw AuthError.unknown
        }
        
        let credentials = ["username": username, "password": password]
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.httpBody = try? JSONEncoder().encode(credentials)
        
        let (data, response) = try await URLSession.shared.data(for: request)
        
        guard let httpResponse = response as? HTTPURLResponse,
              httpResponse.statusCode == 200 else {
            throw AuthError.invalidCredentials
        }
        
        return try JSONDecoder().decode(User.self, from: data)
    }
    
    func register(username: String, password: String) async throws -> User {
        // Simulate network request
        try await Task.sleep(nanoseconds: 1_000_000_000) // 1 second delay
        
        // Mock registration - replace with actual API call
        return User(id: UUID().uuidString, username: username, token: "mock_token")
    }
}
