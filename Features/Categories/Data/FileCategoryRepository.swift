//
//  FileCategoryRepository.swift
//  Finora
//
//  Created by hamid Vahed on 12/26/26.
//

import Foundation

final class FileCategoryRepository: CategoryRepository {
    private var categories: [Category] = [
        Category(id: UUID(), name: "Salary"),
        Category(id: UUID(), name: "Food")
    ]

    private let fileURL = FileManager.default.urls(
        for: .documentDirectory,
        in: .userDomainMask
    )[0].appendingPathComponent("categories.json")

    init() {
        load()
    }

    func fetchCategories() -> [Category] {
        categories
    }

    func addCategory(_ category: Category) {
        categories.append(category)
        save()
    }

    private func load() {
        guard
            let data = try? Data(contentsOf: fileURL),
            let saved = try? JSONDecoder().decode([Category].self, from: data)
        else {
            return
        }
        categories = saved
    }

    private func save() {
        guard let data = try? JSONEncoder().encode(categories) else {
            return
        }
        try? data.write(to: fileURL)
    }
    
    func deleteCategory(id: UUID) {
        categories.removeAll { $0.id == id }
        save()
    }
    
    func updateCategory(_ category: Category) {
        guard let index = categories.firstIndex(where: { $0.id == category.id }) else {
            return
        }
        categories[index] = category
        save()
    }
}
