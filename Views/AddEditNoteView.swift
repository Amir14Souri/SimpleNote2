import SwiftUI

enum NoteMode {
    case add
    case edit(Note)
}

struct AddEditNoteView: View {
    let mode: NoteMode
    let onSave: (String, String) -> Void
    
    @Environment(\.presentationMode) var presentationMode
    @State private var title: String = ""
    @State private var content: String = ""
    
    init(mode: NoteMode, onSave: @escaping (String, String) -> Void) {
        self.mode = mode
        self.onSave = onSave
        
        if case .edit(let note) = mode {
            _title = State(initialValue: note.title)
            _content = State(initialValue: note.content)
        }
    }
    
    var body: some View {
        NavigationView {
            Form {
                Section {
                    TextField("Title", text: $title)
                    TextEditor(text: $content)
                        .frame(height: 200)
                }
            }
            .navigationTitle(mode == .add ? "Add Note" : "Edit Note")
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        presentationMode.wrappedValue.dismiss()
                    }
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") {
                        onSave(title, content)
                        presentationMode.wrappedValue.dismiss()
                    }
                    .disabled(title.isEmpty || content.isEmpty)
                }
            }
        }
    }
}
