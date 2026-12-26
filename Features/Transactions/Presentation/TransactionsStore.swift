//
//  TransactionsStore.swift
//  Finora
//
//  Created by hamid Vahed on 12/26/26.
//

import Observation

@Observable
final class TransactionsStore {
    private let getTransactions = GetTransactionsUseCase(
        repository: InMemoryTransactionRepository()
    )

    private(set) var state = TransactionsState(transactions: [])

    func send(_ intent: TransactionsIntent) {
        switch intent {
        case .onAppear:
            state = TransactionsState(
                transactions: getTransactions.execute()
            )
        }
    }
}
