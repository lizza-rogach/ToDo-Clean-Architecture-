//
//  CreateNoteUseCase.swift
//  ToDoList
//
//  Created by Liza on 30.10.25.
//
import Foundation

protocol CreateNoteUseCase {
    func execute(note: Note)
}

final class CreateNoteUseCaseImpl: CreateNoteUseCase {
    private let repo: CreateNoteRepo
    init(repo: CreateNoteRepo) {
        self.repo = repo
    }
    
    func execute(note: Note) {
        repo.createNote(note: note)
    }
}
