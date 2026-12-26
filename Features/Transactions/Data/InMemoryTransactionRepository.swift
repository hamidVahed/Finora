//
//  InMemoryTransactionRepository.swift
//  Finora
//
//  Created by hamid Vahed on 12/26/26.
//

import Foundation

struct InMemoryTransactionRepository: TransactionRepository {
    func fetchTransactions() -> [Transaction] {
        [
            Transaction(
                id: UUID(),
                title: "حقوق",
                amount: 12_000_000,
                isIncome: true
            ),
            Transaction(
                id: UUID(),
                title: "خرید خانه",
                amount: 850_000,
                isIncome: false
            )
        ]
    }
}
