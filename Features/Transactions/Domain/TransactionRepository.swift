//
//  TransactionRepository.swift
//  Finora
//
//  Created by hamid Vahed on 12/26/26.
//

protocol TransactionRepository {
    func fetchTransactions() -> [Transaction]
}
