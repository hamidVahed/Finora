//
//  TransactionsIntent.swift
//  Finora
//
//  Created by hamid Vahed on 12/26/26.
//

import Foundation

enum TransactionsIntent {
    case onAppear
    case add(title: String, amount: Decimal, isIncome: Bool, categoryId: UUID?, accountId: UUID?)
    case delete(id: UUID)
    case update(Transaction)
}
