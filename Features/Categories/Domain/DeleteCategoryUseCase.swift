//
//  DeleteCategoryUseCase.swift
//  Finora
//
//  Created by hamid Vahed on 12/26/26.
//

import Foundation

struct DeleteCategoryUseCase {
    private let repository: CategoryRepository

    init(repository: CategoryRepository) {
        self.repository = repository
    }

    func execute(id: UUID) {
        repository.deleteCategory(id: id)
    }
}
