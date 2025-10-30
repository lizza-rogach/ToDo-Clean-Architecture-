//
//  Note.swift
//  ToDoList
//
//  Created by Liza on 30.10.25.
//
import Foundation

struct Note: Identifiable, Hashable {
    var id: String = UUID().uuidString
    var title: String
    var body: String
}
