//
//  AddCategoryUseCase.swift
//  Finora
//
//  Created by hamid Vahed on 12/26/26.
//

struct AddCategoryUseCase {
    private let repository: CategoryRepository

    init(repository: CategoryRepository) {
        self.repository = repository
    }

    func execute(_ category: Category) {
        repository.addCategory(category)
    }
}
