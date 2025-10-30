//
//  ContentViewModel.swift
//  ToDoList
//
//  Created by Liza on 10.11.25.
//

import Foundation
import Combine

class ContentViewModel: ObservableObject {
   // create
    //fetch
    //update
    @Published var notes: [Note] = []
    
    private let createUseCase: CreateNoteUseCase
    private let fetchNoteUseCase: FetchNoteUseCase
    private let deleteNoteUseCase: DeleteNoteUseCase
    
    init(createUseCase: CreateNoteUseCase, fetchNoteUseCase: FetchNoteUseCase, deleteNoteUseCase: DeleteNoteUseCase) {
        self.createUseCase = createUseCase
        self.fetchNoteUseCase = fetchNoteUseCase
        self.deleteNoteUseCase = deleteNoteUseCase
    }
    func createNote(title: String, text: String){
        createUseCase.execute(note: Note(title: title, body: text))
        fetchNotes()
    }
    
    func fetchNotes(){
       notes = fetchNoteUseCase.execute()
        
    }
    
    func deleteNote(noteId: String){
        deleteNoteUseCase.execute(noteId: noteId)
    }
}
