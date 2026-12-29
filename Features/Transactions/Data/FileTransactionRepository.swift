//
//  FileTransactionRepository.swift
//  Finora
//

import Foundation

final class FileTransactionRepository: TransactionRepository {
    private var transactions: [Transaction] = [
        Transaction(
            id: UUID(),
            title: "Salary",
            amount: 12_000_000,
            isIncome: true,
            categoryId: nil,
            accountId: nil
        ),
        Transaction(
            id: UUID(),
            title: "Groceries",
            amount: 850_000,
            isIncome: false,
            categoryId: nil,
            accountId: nil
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
    
    func deleteTransaction(id: UUID) {
        transactions.removeAll { $0.id == id }
        save()
    }
    
    func updateTransaction(_ transaction: Transaction) {
        guard let index = transactions.firstIndex(where: { $0.id == transaction.id }) else {
            return
        }
        transactions[index] = transaction
        save()
    }
    
    func clearCategory(id: UUID) {
        transactions = transactions.map { transaction in
            guard transaction.categoryId == id else {
                return transaction
            }
            return Transaction(
                id: transaction.id,
                title: transaction.title,
                amount: transaction.amount,
                isIncome: transaction.isIncome,
                categoryId: nil,
                accountId: transaction.accountId
            )
        }
        save()
    }
    
    func clearAccount(id: UUID) {
        transactions = transactions.map { transaction in
            guard transaction.accountId == id else {
                return transaction
            }
            return Transaction(
                id: transaction.id,
                title: transaction.title,
                amount: transaction.amount,
                isIncome: transaction.isIncome,
                categoryId: transaction.categoryId,
                accountId: nil
            )
        }
        save()
    }
}
