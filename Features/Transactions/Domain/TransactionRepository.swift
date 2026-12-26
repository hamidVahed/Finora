//
//  TransactionRepository.swift
//  Finora
//
//  Created by hamid Vahed on 12/26/26.
//

protocol TransactionRepository: AnyObject {
    func fetchTransactions() -> [Transaction]
    func addTransaction(_ transaction: Transaction)
}
