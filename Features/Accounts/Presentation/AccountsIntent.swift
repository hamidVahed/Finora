//
//  AccountsIntent.swift
//  Finora
//

import Foundation

enum AccountsIntent {
    case onAppear
    case add(name: String)
    case delete(id: UUID)
    case update(Account)
}
