//
//  DeleteTransactionUseCase.swift
//  Finora
//
//  Created by hamid Vahed on 12/26/26.
//

import Foundation

struct DeleteTransactionUseCase {
    private let repository: TransactionRepository

    init(repository: TransactionRepository) {
        self.repository = repository
    }

    func execute(id: UUID) {
        repository.deleteTransaction(id: id)
    }
}
