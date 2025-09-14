import Foundation

@MainActor
class AuthViewModel: ObservableObject {
    @Published var isAuthenticated = false
    @Published var user: User?
    @Published var error: String?
    @Published var isLoading = false
    
    func login(username: String, password: String) {
        isLoading = true
        error = nil
        
        Task {
            do {
                let user = try await AuthService.shared.login(username: username, password: password)
                self.user = user
                self.isAuthenticated = true
            } catch {
                self.error = error.localizedDescription
            }
            self.isLoading = false
        }
    }
    
    func register(username: String, password: String) {
        isLoading = true
        error = nil
        
        Task {
            do {
                let user = try await AuthService.shared.register(username: username, password: password)
                self.user = user
                self.isAuthenticated = true
            } catch {
                self.error = error.localizedDescription
            }
            self.isLoading = false
        }
    }
    
    func logout() {
        user = nil
        isAuthenticated = false
    }
}
