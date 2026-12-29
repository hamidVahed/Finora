//
//  TransactionsStore.swift
//  Finora
//

import Foundation
import Observation

@Observable
final class TransactionsStore {
    private let repository = SharedTransactionRepository.shared
    private let categoryRepository = SharedCategoryRepository.shared
    private let accountRepository = SharedAccountRepository.shared
    private let getTransactions: GetTransactionsUseCase
    private let addTransaction: AddTransactionUseCase
    private let deleteTransaction: DeleteTransactionUseCase
    private let updateTransaction: UpdateTransactionUseCase
    private let getCategories: GetCategoriesUseCase
    private let getAccounts: GetAccountsUseCase

    private(set) var state = TransactionsState(transactions: [], categories: [], accounts: [])

    init() {
        getTransactions = GetTransactionsUseCase(repository: repository)
        addTransaction = AddTransactionUseCase(repository: repository)
        deleteTransaction = DeleteTransactionUseCase(repository: repository)
        updateTransaction = UpdateTransactionUseCase(repository: repository)
        getCategories = GetCategoriesUseCase(repository: categoryRepository)
        getAccounts = GetAccountsUseCase(repository: accountRepository)
    }
    
    func send(_ intent: TransactionsIntent) {
        switch intent {
        case .onAppear:
            reload()
        case .add(let title, let amount, let isIncome, let categoryId, let accountId):
            addTransaction.execute(
                Transaction(
                    id: UUID(),
                    title: title,
                    amount: amount,
                    isIncome: isIncome,
                    categoryId: categoryId,
                    accountId: accountId
                )
            )
            reload()
        case .delete(let id):
            deleteTransaction.execute(id: id)
            reload()
        case .update(let transaction):
            updateTransaction.execute(transaction)
            reload()
        }
    }

    private func reload() {
        state = TransactionsState(
            transactions: getTransactions.execute(),
            categories: getCategories.execute(),
            accounts: getAccounts.execute()
        )
    }
}
