//
//  Transaction.swift
//  Finora
//
//  Created by hamid Vahed on 12/26/26.
//

import Foundation

struct Transaction: Identifiable {
    let id: UUID
    let title: String
    let amount: Decimal
    let isIncome: Bool
}
