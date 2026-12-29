//
//  FileAccountRepository.swift
//  Finora
//

import Foundation

final class FileAccountRepository: AccountRepository {
    private var accounts: [Account] = [
        Account(id: UUID(), name: "Cash"),
        Account(id: UUID(), name: "Bank")
    ]

    private let fileURL = FileManager.default.urls(
        for: .documentDirectory,
        in: .userDomainMask
    )[0].appendingPathComponent("accounts.json")

    init() {
        load()
    }

    func fetchAccounts() -> [Account] {
        accounts
    }

    func addAccount(_ account: Account) {
        accounts.append(account)
        save()
    }

    private func load() {
        guard
            let data = try? Data(contentsOf: fileURL),
            let saved = try? JSONDecoder().decode([Account].self, from: data)
        else {
            return
        }
        accounts = saved
    }

    private func save() {
        guard let data = try? JSONEncoder().encode(accounts) else {
            return
        }
        try? data.write(to: fileURL)
    }
    
    func deleteAccount(id: UUID) {
        accounts.removeAll { $0.id == id }
        save()
    }
    
    func updateAccount(_ account: Account) {
            guard let index = accounts.firstIndex(where: { $0.id == account.id }) else {
                return
            }
            accounts[index] = account
            save()
        }
}
