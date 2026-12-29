//
//  ClearCategoryFromTransactionsUseCase.swift
//  Finora
//
//  Created by hamid Vahed on 12/26/26.
//

import Foundation

struct ClearCategoryFromTransactionsUseCase {
    private let repository: TransactionRepository

    init(repository: TransactionRepository) {
        self.repository = repository
    }

    func execute(id: UUID) {
        repository.clearCategory(id: id)
    }
}
