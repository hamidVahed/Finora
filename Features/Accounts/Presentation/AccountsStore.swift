//
//  AccountsStore.swift
//  Finora
//

import Foundation
import Observation

@Observable
final class AccountsStore {
    private let repository = SharedAccountRepository.shared
    private let getAccounts: GetAccountsUseCase
    private let addAccount: AddAccountUseCase
    private let deleteAccount: DeleteAccountUseCase
    private let updateAccount: UpdateAccountUseCase

    private(set) var state = AccountsState(accounts: [])

    init() {
        getAccounts = GetAccountsUseCase(repository: repository)
        addAccount = AddAccountUseCase(repository: repository)
        deleteAccount = DeleteAccountUseCase(repository: repository)
        updateAccount = UpdateAccountUseCase(repository: repository)
    }

    func send(_ intent: AccountsIntent) {
        switch intent {
        case .onAppear:
            reload()
        case .add(let name):
            let trimmed = name.trimmingCharacters(in: .whitespacesAndNewlines)
            guard !trimmed.isEmpty else {
                return
            }
            addAccount.execute(
                Account(id: UUID(), name: trimmed)
            )
            reload()
        case .delete(let id):
            deleteAccount.execute(id: id)
            reload()
        case .update(let account):
            let trimmed = account.name.trimmingCharacters(in: .whitespacesAndNewlines)
            guard !trimmed.isEmpty else {
                return
            }
            updateAccount.execute(
                Account(id: account.id, name: trimmed)
            )
            reload()
        }
    }

    private func reload() {
        state = AccountsState(
            accounts: getAccounts.execute()
        )
    }
}
