//
//  ChecklistItem.swift
//  Shelly
//
//  Created by Daniel Moreno on 11/16/24.
//
import Foundation
import SwiftData

@Model
class ChecklistItem: Identifiable {
    @Attribute(.unique) var id: UUID
    var name: String
    var isSelected: Bool
    var notes: String
    private var typeString: String // Replace enum with a string for persistence

    // Computed property to get and set ItemType from typeString
    var type: ItemType {
        get {
            ItemType(rawValue: typeString) ?? .checkbox // Default to .checkbox
        }
        set {
            typeString = newValue.rawValue
        }
    }

    init(id: UUID = UUID(), name: String, isSelected: Bool = false, notes: String = "", type: ItemType) {
        self.id = id
        self.name = name
        self.isSelected = isSelected
        self.notes = notes
        self.typeString = type.rawValue
    }
}

// Enum to specify the type of item
enum ItemType: String {
    case checkbox
    case textfield
}
