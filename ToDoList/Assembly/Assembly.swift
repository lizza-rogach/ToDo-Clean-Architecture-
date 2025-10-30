//
//  Assembly.swift
//  ToDoList
//
//  Created by Liza on 10.11.25.
//
import Foundation
import CoreData

class Assembly {
    static func createContentViewModel() -> ContentViewModel {
        
        let context = PersistentController()
        let dataSourceImpl = CoreDataManager(context: context.persistentContainer.viewContext)
        let noteRepo = NoteRepositoryImpl(dataSource: dataSourceImpl)
        
        // create
       
        let createNoteUseCase = CreateNoteUseCaseImpl(repo: noteRepo)
        
        //fetch
        
        let fetchNoteUseCase = FetchNoteUseCaseImpl(repo: noteRepo)
        
        //delete
        
        let deleteNoteUseCase = DeleteNoteUseCaseImpl(repo: noteRepo)
        
        let contetnViewModel = ContentViewModel(createUseCase: createNoteUseCase,
                                                fetchNoteUseCase: fetchNoteUseCase,
                                                deleteNoteUseCase: deleteNoteUseCase)
        
        return contetnViewModel
        
    }
    
    static func createDetailViewModel(note: Note) -> NoteDetailViewModel {
        
        
        let context = PersistentController()
        let dataSourceImpl = CoreDataManager(context: context.persistentContainer.viewContext)
        let noteRepo = NoteRepositoryImpl(dataSource: dataSourceImpl)
        //update
        let updateUseCase = UpdateNoteUseCaseImpl(repo: noteRepo)
        return NoteDetailViewModel(updateNoteUseCase: updateUseCase, note: note)
    }
}
