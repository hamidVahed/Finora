//
//  GetAccountsUseCase.swift
//  Finora
//

struct GetAccountsUseCase {
    private let repository: AccountRepository

    init(repository: AccountRepository) {
        self.repository = repository
    }

    func execute() -> [Account] {
        repository.fetchAccounts()
    }
}
