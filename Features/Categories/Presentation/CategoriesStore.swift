//
//  CategoriesStore.swift
//  Finora
//

import Foundation
import Observation

@Observable
final class CategoriesStore {
    private let repository = SharedCategoryRepository.shared
    private let transactionRepository = SharedTransactionRepository.shared
    private let getCategories: GetCategoriesUseCase
    private let addCategory: AddCategoryUseCase
    private let deleteCategory: DeleteCategoryUseCase
    private let updateCategory: UpdateCategoryUseCase
    private let clearCategoryFromTransactions: ClearCategoryFromTransactionsUseCase

    private(set) var state = CategoriesState(categories: [])

    init() {
        getCategories = GetCategoriesUseCase(repository: repository)
        addCategory = AddCategoryUseCase(repository: repository)
        deleteCategory = DeleteCategoryUseCase(repository: repository)
        updateCategory = UpdateCategoryUseCase(repository: repository)
        clearCategoryFromTransactions = ClearCategoryFromTransactionsUseCase(
            repository: transactionRepository
        )
    }

    func send(_ intent: CategoriesIntent) {
        switch intent {
        case .onAppear:
            reload()
        case .add(let name):
            let trimmed = name.trimmingCharacters(in: .whitespacesAndNewlines)
            guard !trimmed.isEmpty else {
                return
            }
            addCategory.execute(
                Category(id: UUID(), name: trimmed)
            )
            reload()
        case .delete(let id):
            deleteCategory.execute(id: id)
            clearCategoryFromTransactions.execute(id: id)
            reload()
        case .update(let category):
            let trimmed = category.name.trimmingCharacters(in: .whitespacesAndNewlines)
            guard !trimmed.isEmpty else {
                return
            }
            updateCategory.execute(
                Category(id: category.id, name: trimmed)
            )
            reload()
        }
    }

    private func reload() {
        state = CategoriesState(
            categories: getCategories.execute()
        )
    }
}
