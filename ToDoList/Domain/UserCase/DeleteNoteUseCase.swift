//
//  DeleteNoteUseCase.swift
//  ToDoList
//
//  Created by Liza on 30.10.25.
//

import Foundation

protocol DeleteNoteUseCase {
    func execute(noteId: String)
}

final class DeleteNoteUseCaseImpl: DeleteNoteUseCase {
    private let repo : DeleteNoteRepo
    init(repo: DeleteNoteRepo) {
        self.repo = repo
    }
    func execute(noteId: String) {
        repo.deleteNote(noteId: noteId)
    }
}
