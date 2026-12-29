//
//  DeleteAccountUseCase.swift
//  Finora
//

import Foundation

struct DeleteAccountUseCase {
    private let repository: AccountRepository

    init(repository: AccountRepository) {
        self.repository = repository
    }

    func execute(id: UUID) {
        repository.deleteAccount(id: id)
    }
}
