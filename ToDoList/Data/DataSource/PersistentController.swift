//
//  PersistentController.swift
//  ToDoList
//
//  Created by Liza on 10.11.25.
//

import Foundation
import CoreData

final class PersistentController {
    lazy var persistentContainer: NSPersistentContainer = {
        let container = NSPersistentContainer(name: "noteDb")
        container.loadPersistentStores(completionHandler: { (storeDescription, error) in
            if let error = error as NSError? {
                fatalError("Unresolved error \(error), \(error.userInfo)")
            }
        })
        return container
    }()
    
}
