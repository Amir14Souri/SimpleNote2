import Foundation

@MainActor
class NotesViewModel: ObservableObject {
    @Published var notes: [Note] = []
    @Published var error: String?
    @Published var isLoading = false
    
    func fetchNotes() {
        isLoading = true
        error = nil
        
        Task {
            do {
                notes = try await NoteService.shared.fetchNotes()
            } catch {
                self.error = error.localizedDescription
            }
            isLoading = false
        }
    }
    
    func addNote(title: String, content: String) {
        Task {
            do {
                let note = try await NoteService.shared.addNote(title: title, content: content)
                notes.append(note)
            } catch {
                self.error = error.localizedDescription
            }
        }
    }
    
    func updateNote(_ note: Note) {
        Task {
            do {
                try await NoteService.shared.updateNote(note)
                if let index = notes.firstIndex(where: { $0.id == note.id }) {
                    notes[index] = note
                }
            } catch {
                self.error = error.localizedDescription
            }
        }
    }
    
    func deleteNote(id: String) {
        Task {
            do {
                try await NoteService.shared.deleteNote(id: id)
                notes.removeAll { $0.id == id }
            } catch {
                self.error = error.localizedDescription
            }
        }
    }
}
