//
//  UpdateNoteRepo.swift
//  ToDoList
//
//  Created by Liza on 30.10.25.
//

import Foundation

protocol UpdateNoteRepo {
    func updateNote(noteId: String, note: Note)
}
