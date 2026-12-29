//
//  GetCategoriesUseCase.swift
//  Finora
//
//  Created by hamid Vahed on 12/26/26.
//

struct GetCategoriesUseCase {
    private let repository: CategoryRepository

    init(repository: CategoryRepository) {
        self.repository = repository
    }

    func execute() -> [Category] {
        repository.fetchCategories()
    }
}
