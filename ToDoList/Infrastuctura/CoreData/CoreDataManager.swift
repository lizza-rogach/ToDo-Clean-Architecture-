//
//  CoreDataManager.swift
//  ToDoList
//
//  Created by Liza on 10.11.25.
//

import Foundation
import CoreData

final class CoreDataManager: NoteDataSource {
    
    private let context: NSManagedObjectContext
    init(context: NSManagedObjectContext) {
        self.context = context
    }
 
    
    func createNote(note: Note) {
        let savedNote = NoteMapper.toEmtity(note, context: context)
        try? context.save()
    }

    func fetchNotes() -> [Note] {
        let req = NoteEntity.fetchRequest()
        if let notes = try? context.fetch(req) {
            let notesDomain = notes.map{
                NoteMapper.toDomain(entity: $0)
            }
            return notesDomain
        }
        return []
    }
    
    
    
    func updateNote(_ noteId: String, note: Note) {
        let req = NoteEntity.fetchRequest()
         req.predicate = NSPredicate(format: "id == %@", noteId)
         
         if let notes = try? context.fetch(req), !notes.isEmpty, let resultNote = notes.first{
             resultNote.text = note.body
             resultNote.title = note.title
             resultNote.data = Date()
             
             try? context.save()
         }
    }
    
    func deleteNote(_ noteId: String) {
       let req = NoteEntity.fetchRequest()
        req.predicate = NSPredicate(format: "id == %@", noteId)
        
        if let notes = try? context.fetch(req), !notes.isEmpty, let resultNote = notes.first{
            context.delete(resultNote)
            try? context.save()
        }
    }
}
