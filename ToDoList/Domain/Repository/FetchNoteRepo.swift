//
//  FetchNoteRepo.swift
//  ToDoList
//
//  Created by Liza on 30.10.25.
//

import Foundation

protocol FetchNoteRepo {
    func fetchNote() -> [Note]
}
