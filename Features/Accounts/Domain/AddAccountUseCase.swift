//
//  AddAccountUseCase.swift
//  Finora
//

struct AddAccountUseCase {
    private let repository: AccountRepository

    init(repository: AccountRepository) {
        self.repository = repository
    }

    func execute(_ account: Account) {
        repository.addAccount(account)
    }
}
