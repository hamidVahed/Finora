//
//  AccountRepository.swift
//  Finora
//

import Foundation

protocol AccountRepository {
    func fetchAccounts() -> [Account]
    func addAccount(_ account: Account)
    func deleteAccount(id: UUID)
    func updateAccount(_ account: Account)
}
