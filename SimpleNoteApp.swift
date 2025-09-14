import SwiftUI

@main
struct SimpleNoteApp: App {
    @StateObject private var authViewModel = AuthViewModel()
    
    var body: some Scene {
        WindowGroup {
            if authViewModel.isAuthenticated {
                NotesListView()
                    .environmentObject(authViewModel)
                    .environmentObject(NotesViewModel())
            } else {
                LoginView()
                    .environmentObject(authViewModel)
            }
        }
    }
}
