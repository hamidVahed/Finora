//
//  InMemoryTransactionRepository.swift
//  Finora
//
//  Created by hamid Vahed on 12/26/26.
//

import Foundation

final class InMemoryTransactionRepository: TransactionRepository {
    private var transactions: [Transaction] = [
        Transaction(
            id: UUID(),
            title: "Salary",
            amount: 12_000_000,
            isIncome: true
        ),
        Transaction(
            id: UUID(),
            title: "Groceries",
            amount: 850_000,
            isIncome: false
        )
    ]

    func fetchTransactions() -> [Transaction] {
        transactions
    }

    func addTransaction(_ transaction: Transaction) {
        transactions.append(transaction)
    }
}
