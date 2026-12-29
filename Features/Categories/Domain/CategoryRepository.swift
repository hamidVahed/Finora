//
//  CategoryRepository.swift
//  Finora
//
//  Created by hamid Vahed on 12/26/26.
//

import Foundation

protocol CategoryRepository {
    func fetchCategories() -> [Category]
    func addCategory(_ category: Category)
    func deleteCategory(id: UUID)
    func updateCategory(_ category: Category)
}
