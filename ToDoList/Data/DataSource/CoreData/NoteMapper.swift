//
//  NoteMapper.swift
//  ToDoList
//
//  Created by Liza on 10.11.25.
//

import Foundation
import CoreData

struct NoteMapper {
    static func toEmtity(_ note: Note, context: NSManagedObjectContext) -> NoteEntity {
     let entitie = NoteEntity(context: context)
        entitie.id = note.id
        entitie.text = note.body
        entitie.title = note.title
        entitie.data = Date()
        return entitie
    }
    
    static func toDomain(entity: NoteEntity) -> Note {
        let noteTitle = entity.title ?? ""
        let noteBody = entity.text ?? ""
        return Note(id: entity.id!, title: noteTitle, body: noteBody)
    }
}

