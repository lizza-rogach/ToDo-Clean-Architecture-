//
//  FetchNoteUseCase.swift
//  ToDoList
//
//  Created by Liza on 30.10.25.
//
import Foundation

protocol FetchNoteUseCase {
    func execute() -> [Note]
}

final class FetchNoteUseCaseImpl: FetchNoteUseCase {
    private let repo: FetchNoteRepo
    init(repo: FetchNoteRepo) {
        self.repo = repo
    }
    func execute() -> [Note] {
        repo.fetchNote()
    }
    
}
