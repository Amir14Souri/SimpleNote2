import Foundation

enum APIConfig {
    static let baseURL = "http://188.245.205.57:8000/api"
    
    static var headers: [String: String] {
        var headers = ["Content-Type": "application/json"]
        if let token = UserDefaults.standard.string(forKey: "accessToken") {
            headers["Authorization"] = "Bearer \(token)"
        }
        return headers
    }
}
