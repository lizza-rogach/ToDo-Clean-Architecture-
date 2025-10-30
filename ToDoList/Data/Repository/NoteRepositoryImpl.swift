//
//  NoteRepositoryImpl.swift
//  ToDoList
//
//  Created by Liza on 10.11.25.
//
import Foundation

final class NoteRepositoryImpl:CreateNoteRepo, DeleteNoteRepo, FetchNoteRepo, UpdateNoteRepo {
   
  
    private let dataSource: NoteDataSource
    
    init(dataSource: NoteDataSource) {
        self.dataSource = dataSource
    }
    
    func createNote(note: Note) {
        dataSource.createNote(note: note)
    }
    
    func deleteNote(noteId: String) {
        dataSource.deleteNote(noteId)
    }
    
    func fetchNote() -> [Note] {
        dataSource.fetchNotes()
    }
    
    func updateNote(noteId: String, note: Note) {
        dataSource.updateNote(noteId, note: note)
    }
}
    

