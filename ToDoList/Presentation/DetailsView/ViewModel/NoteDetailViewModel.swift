//
//  NoteDetailViewModel.swift
//  ToDoList
//
//  Created by Liza on 11.11.25.
//
import Foundation
import Combine

class NoteDetailViewModel: ObservableObject{
    
    private let updateNoteUseCase: UpdateNoteUseCase
   @Published var note: Note
    init(updateNoteUseCase: UpdateNoteUseCase, note: Note) {
        self.updateNoteUseCase = updateNoteUseCase
        self.note = note
    }
    
    func updateNote(id: String, note: Note){
        updateNoteUseCase.execute(noteId: id, note: note)
    }
}
