
//
//  UpdateAccountUseCase.swift
//  Finora
//

import Foundation

struct UpdateAccountUseCase {
    private let repository: AccountRepository

    init(repository: AccountRepository) {
        self.repository = repository
    }

    func execute(_ account: Account) {
        repository.updateAccount(account)
    }
}
