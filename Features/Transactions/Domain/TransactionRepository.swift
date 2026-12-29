//
//  TransactionRepository.swift
//  Finora
//

import Foundation

protocol TransactionRepository: AnyObject {
    func fetchTransactions() -> [Transaction]
    func addTransaction(_ transaction: Transaction)
    func deleteTransaction(id: UUID)
    func updateTransaction(_ transaction: Transaction)
    func clearCategory(id: UUID)
    func clearAccount(id: UUID)
}
