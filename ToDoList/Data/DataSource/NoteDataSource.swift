//
//  NoteDataSource.swift
//  ToDoList
//
//  Created by Liza on 10.11.25.
//
import Foundation

protocol NoteDataSource {
    func createNote(note: Note)
    func fetchNotes() -> [Note]
    func updateNote(_ noteId: String, note: Note)
    func deleteNote(_ noteId: String)
}
