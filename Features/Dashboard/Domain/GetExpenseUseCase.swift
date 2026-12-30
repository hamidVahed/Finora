//
//  GetExpenseUseCase.swift
//  Finora
//

import Foundation

struct GetExpenseUseCase {
    private let repository: TransactionRepository

    init(repository: TransactionRepository) {
        self.repository = repository
    }

    func execute() -> Decimal {
        repository.fetchTransactions().reduce(Decimal(0)) { total, transaction in
            if transaction.isIncome {
                return total
            } else {
                return total + transaction.amount
            }
        }
    }
}
