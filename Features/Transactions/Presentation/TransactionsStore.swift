//
//  TransactionsStore.swift
//  Finora
//
//  Created by hamid Vahed on 12/26/26.
//

import Foundation
import Observation

@Observable
final class TransactionsStore {
    private let repository = InMemoryTransactionRepository()
    private let getTransactions: GetTransactionsUseCase
    private let addTransaction: AddTransactionUseCase

    private(set) var state = TransactionsState(transactions: [])

    init() {
        getTransactions = GetTransactionsUseCase(repository: repository)
        addTransaction = AddTransactionUseCase(repository: repository)
    }

    func send(_ intent: TransactionsIntent) {
        switch intent {
        case .onAppear:
            reload()
        case .addSample:
            addTransaction.execute(
                Transaction(
                    id: UUID(),
                    title: "هدیه",
                    amount: 200_000,
                    isIncome: true
                )
            )
            reload()
        }
    }

    private func reload() {
        state = TransactionsState(
            transactions: getTransactions.execute()
        )
    }
}
