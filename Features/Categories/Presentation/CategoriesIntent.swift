//
//  CategoriesIntent.swift
//  Finora
//

import Foundation

enum CategoriesIntent {
    case onAppear
    case add(name: String)
    case delete(id: UUID)
    case update(Category)
}
