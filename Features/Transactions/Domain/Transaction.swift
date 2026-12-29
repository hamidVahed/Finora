//
//  Transaction.swift
//  Finora
//
//  Created by hamid Vahed on 12/26/26.
//

import Foundation

struct Transaction: Identifiable, Codable {
    let id: UUID
    let title: String
    let amount: Decimal
    let isIncome: Bool
    let categoryId: UUID?
    let accountId: UUID?
}
