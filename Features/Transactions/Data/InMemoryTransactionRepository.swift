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

    private let fileURL = FileManager.default.urls(
        for: .documentDirectory,
        in: .userDomainMask
    )[0].appendingPathComponent("transactions.json")

    init() {
        load()
    }

    func fetchTransactions() -> [Transaction] {
        transactions
    }

    func addTransaction(_ transaction: Transaction) {
        transactions.append(transaction)
        save()
    }

    private func load() {
        guard
            let data = try? Data(contentsOf: fileURL),
            let saved = try? JSONDecoder().decode([Transaction].self, from: data)
        else {
            return
        }
        transactions = saved
    }

    private func save() {
        guard let data = try? JSONEncoder().encode(transactions) else {
            return
        }
        try? data.write(to: fileURL)
    }
}
