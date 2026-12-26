//
//  GetTransactionsUseCase.swift
//  Finora
//
//  Created by hamid Vahed on 12/26/26.
//

struct GetTransactionsUseCase {
    private let repository: TransactionRepository

    init(repository: TransactionRepository) {
        self.repository = repository
    }

    func execute() -> [Transaction] {
        repository.fetchTransactions()
    }
}
