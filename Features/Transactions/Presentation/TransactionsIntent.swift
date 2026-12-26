//
//  TransactionsIntent.swift
//  Finora
//
//  Created by hamid Vahed on 12/26/26.
//

import Foundation

enum TransactionsIntent {
    case onAppear
    case add(title: String, amount: Decimal, isIncome: Bool)
}
