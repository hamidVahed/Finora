//
//  SharedTransactionRepository.swift
//  Finora
//
//  Created by hamid Vahed on 12/26/26.
//

enum SharedTransactionRepository {
    static let shared = InMemoryTransactionRepository()
}
