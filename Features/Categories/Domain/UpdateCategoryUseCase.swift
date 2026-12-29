//
//  UpdateCategoryUseCase.swift
//  Finora
//

import Foundation

struct UpdateCategoryUseCase {
    private let repository: CategoryRepository

    init(repository: CategoryRepository) {
        self.repository = repository
    }

    func execute(_ category: Category) {
        repository.updateCategory(category)
    }
}
