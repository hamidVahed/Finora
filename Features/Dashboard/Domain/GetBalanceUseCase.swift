//
//  GetBalanceUseCase.swift
//  Finora
//
//  Created by hamid Vahed on 12/26/26.
//

import Foundation

struct GetBalanceUseCase {
    private let repository: TransactionRepository

    init(repository: TransactionRepository) {
        self.repository = repository
    }

    func execute() -> Decimal {
        repository.fetchTransactions().reduce(Decimal(0)) { total, transaction in
            if transaction.isIncome {
                return total + transaction.amount
            } else {
                return total - transaction.amount
            }
        }
    }
}
