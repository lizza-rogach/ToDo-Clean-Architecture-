//
//  NoteDetailView.swift
//  ToDoList
//
//  Created by Liza on 11.11.25.
//
import SwiftUI

struct NoteDetailView: View {
    @StateObject var viewModel: NoteDetailViewModel
   
    @State private var isEditing = false
    @State private var draftTitle:String = ""
    @State private var draftBody: String = ""
    
    var body: some View {
        Group {
            if isEditing {
                Form {
                    Section(header: Text("Title")) {
                        TextField("Add title", text: $draftTitle)
                    }
                    Section(header: Text("Text")) {
                        TextEditor(text: $draftBody)
                            .frame(minHeight: 200)
                    }
                }
            } else {
                ScrollView {
                    VStack(alignment: .leading, spacing: 12) {
                        Text(viewModel.note.title)
                            .font(.title2)
                            .bold()
                        Text(viewModel.note.body)
                            .font(.body)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding()
                }
            }
        }
        .navigationTitle(isEditing ? "Edit Note" : "Note")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                if isEditing {
                    Button("Save") {
                        let newNote = Note(id: viewModel.note.id, title: draftTitle, body: draftBody)
                        
                        viewModel.updateNote(id: viewModel.note.id, note: newNote)
                        viewModel.note = newNote
                        isEditing = false
                    }
                } else {
                    Button("Edit") {
                        isEditing = true
                    }
                }
            }
            if isEditing {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Cancel") {
                        isEditing = false
                    }
 
                }
            }
        }
    }
}


