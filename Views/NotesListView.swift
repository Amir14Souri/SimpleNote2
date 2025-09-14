import SwiftUI

struct NotesListView: View {
    @EnvironmentObject var authViewModel: AuthViewModel
    @EnvironmentObject var notesViewModel: NotesViewModel
    @State private var isAddingNote = false
    @State private var selectedNote: Note?
    
    var body: some View {
        NavigationView {
            Group {
                if notesViewModel.isLoading {
                    ProgressView()
                } else {
                    List {
                        ForEach(notesViewModel.notes) { note in
                            NoteRow(note: note)
                                .onTapGesture {
                                    selectedNote = note
                                }
                        }
                        .onDelete { indexSet in
                            for index in indexSet {
                                notesViewModel.deleteNote(id: notesViewModel.notes[index].id)
                            }
                        }
                    }
                }
            }
            .navigationTitle("Notes")
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Logout") {
                        authViewModel.logout()
                    }
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: { isAddingNote = true }) {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $isAddingNote) {
                AddEditNoteView(mode: .add) { title, content in
                    notesViewModel.addNote(title: title, content: content)
                }
            }
            .sheet(item: $selectedNote) { note in
                AddEditNoteView(mode: .edit(note)) { title, content in
                    var updatedNote = note
                    updatedNote.title = title
                    updatedNote.content = content
                    notesViewModel.updateNote(updatedNote)
                }
            }
        }
        .onAppear {
            notesViewModel.fetchNotes()
        }
    }
}

struct NoteRow: View {
    let note: Note
    
    var body: some View {
        VStack(alignment: .leading) {
            Text(note.title)
                .font(.headline)
            Text(note.content)
                .font(.subheadline)
                .foregroundColor(.gray)
                .lineLimit(2)
        }
        .padding(.vertical, 8)
    }
}
