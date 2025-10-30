//
//  ContentView.swift
//  ToDoList
//
//  Created by Liza on 30.10.25.
//

import SwiftUI

struct ContentView: View {
    
   @State private var path = NavigationPath()
    @State private var isPresentingAdd = false
    @State private var draftTitle: String = ""
    @State private var draftBody: String = ""
    
    @StateObject var viewModel = Assembly.createContentViewModel()
    
    private func deleteNotes(at offsets: IndexSet) {
        
        offsets.forEach { index in
            let deleteNote = viewModel.notes[index]
            viewModel.deleteNote(noteId: deleteNote.id)
        }
        viewModel.notes.remove(atOffsets: offsets)
    }
    
    var body: some View {
        NavigationStack(path: $path){
            List {
                ForEach(viewModel.notes) { note in
                    NavigationLink(value: note) {
                        VStack(alignment: .leading, spacing: 4) {
                            Text(note.title)
                                .font(.headline)
                            Text(note.body)
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                                .lineLimit(1)
                        }
                        .padding(.vertical, 4)
                    }
                }
                .onDelete(perform: deleteNotes)
            }
            .navigationTitle("To Do List")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        isPresentingAdd = true
                    } label: {
                        Image(systemName: "plus")
                    }
                    .accessibilityLabel("Add Note")
                }
            }
            .sheet(isPresented: $isPresentingAdd){
                NavigationStack {
                    Form {
                        Section(header: Text("Title")) {
                            TextField("Title", text: $draftTitle)
                        }
                        Section(header: Text("Body")) {
                           TextEditor(text: $draftBody)
                                .frame(minHeight: 160)
                        }
                    }
                    .onAppear {
                        viewModel.fetchNotes()
                    }
                    .navigationTitle("Add Note")
                    .navigationBarTitleDisplayMode(.inline)
                    .toolbar {
                        ToolbarItem(placement: .topBarLeading) {
                            Button("Cancel") {
                                draftTitle = ""
                                draftBody = ""
                                isPresentingAdd = false
                            }
                        }
                        ToolbarItem(placement: .topBarTrailing) {
                            Button("Save") {
                                viewModel.createNote(title: draftTitle, text: draftBody)
                                isPresentingAdd.toggle()
                            }
                            .disabled(draftTitle.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty && draftBody.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                        }
                    }
                }
            }
            .navigationDestination(for: Note.self) { note in
                if let index = viewModel.notes.firstIndex(of: note) {
                    NoteDetailView(viewModel: Assembly.createDetailViewModel(note: viewModel.notes[index]))
                } else {
                    Text("not found")
                }
            }
        }
    }
}


