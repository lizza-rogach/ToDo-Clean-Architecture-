//
//  NoteEntity+CoreDataClass.swift
//  ToDoList
//
//  Created by Liza on 10.11.25.
//
//

public import Foundation
public import CoreData

public typealias NoteEntityCoreDataClassSet = NSSet

@objc(NoteEntity)
public class NoteEntity: NSManagedObject {

}

public typealias NoteEntityCoreDataPropertiesSet = NSSet

extension NoteEntity {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<NoteEntity> {
        return NSFetchRequest<NoteEntity>(entityName: "NoteEntity")
    }

    @NSManaged public var id: String?
    @NSManaged public var title: String?
    @NSManaged public var text: String?
    @NSManaged public var data: Date?

}

extension NoteEntity : Identifiable {

}
