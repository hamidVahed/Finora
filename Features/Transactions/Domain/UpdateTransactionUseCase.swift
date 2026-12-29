//
//  UpdateTransactionUseCase.swift
//  Finora
//
//  Created by hamid Vahed on 12/26/26.
//

import Foundation

struct UpdateTransactionUseCase {
    private let repository: TransactionRepository

    init(repository: TransactionRepository) {
        self.repository = repository
    }

    func execute(_ transaction: Transaction) {
        repository.updateTransaction(transaction)
    }
}
