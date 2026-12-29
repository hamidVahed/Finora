//
//  ClearAccountFromTransactionsUseCase.swift
//  Finora
//

import Foundation

struct ClearAccountFromTransactionsUseCase {
    private let repository: TransactionRepository

    init(repository: TransactionRepository) {
        self.repository = repository
    }

    func execute(id: UUID) {
        repository.clearAccount(id: id)
    }
}
