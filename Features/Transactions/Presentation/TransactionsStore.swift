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
    private let repository = SharedTransactionRepository.shared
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
        case .add(let title, let amount, let isIncome):
            addTransaction.execute(
                Transaction(
                    id: UUID(),
                    title: title,
                    amount: amount,
                    isIncome: isIncome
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
