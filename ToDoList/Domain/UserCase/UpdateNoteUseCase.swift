//
//  UpdateNoteUseCase.swift
//  ToDoList
//
//  Created by Liza on 30.10.25.
//
import Foundation

protocol UpdateNoteUseCase {
    func execute(noteId: String, note: Note)
}

final class UpdateNoteUseCaseImpl: UpdateNoteUseCase {
    private let repo: UpdateNoteRepo
    init(repo: UpdateNoteRepo) {
        self.repo = repo
    }
    func execute(noteId: String, note: Note) {
        repo.updateNote(noteId: noteId, note: note)
    }
}
