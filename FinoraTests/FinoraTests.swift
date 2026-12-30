//
//  FinoraTests.swift
//  FinoraTests
//

import XCTest
@testable import Finora

final class FinoraTests: XCTestCase {
    func test_getBalance_whenEmpty_returnsZero() {
        let mockRepo = MockTransactionRepository(transactions: [])
        let useCase = GetBalanceUseCase(repository: mockRepo)
        let balance = useCase.execute()
        
        XCTAssertEqual(balance, 0)
    }

    func test_getBalance_withIncomeAndExpense_returnsNetBalance() {
        let mockRepo = MockTransactionRepository(transactions: [
            Transaction(
                id: UUID(),
                title: "Salary",
                amount: 1000,
                isIncome: true,
                categoryId: nil,
                accountId: nil
            ),
            Transaction(
                id: UUID(),
                title: "Coffee",
                amount: 50,
                isIncome: false,
                categoryId: nil,
                accountId: nil
            ),
            Transaction(
                id: UUID(),
                title: "Rent",
                amount: 300,
                isIncome: false,
                categoryId: nil,
                accountId: nil
            )
        ])
        let useCase = GetBalanceUseCase(repository: mockRepo)

        let balance = useCase.execute()

        XCTAssertEqual(balance, 650)
    }
    
    func test_getIncome_withIncomeAndExpense_returnsOnlyIncome() {
        let mockRepo = MockTransactionRepository(transactions: [
            Transaction(
                id: UUID(),
                title: "Salary",
                amount: 1000,
                isIncome: true,
                categoryId: nil,
                accountId: nil
            ),
            Transaction(
                id: UUID(),
                title: "Coffee",
                amount: 50,
                isIncome: false,
                categoryId: nil,
                accountId: nil
            ),
            Transaction(
                id: UUID(),
                title: "Rent",
                amount: 300,
                isIncome: false,
                categoryId: nil,
                accountId: nil
            )
        ])
        let useCase = GetIncomeUseCase(repository: mockRepo)

        let income = useCase.execute()

        XCTAssertEqual(income, 1000)
    }
    
    func test_getExpense_withIncomeAndExpense_returnsOnlyExpense() {
        let mockRepo = MockTransactionRepository(transactions: [
            Transaction(
                id: UUID(),
                title: "Salary",
                amount: 1000,
                isIncome: true,
                categoryId: nil,
                accountId: nil
            ),
            Transaction(
                id: UUID(),
                title: "Coffee",
                amount: 50,
                isIncome: false,
                categoryId: nil,
                accountId: nil
            ),
            Transaction(
                id: UUID(),
                title: "Rent",
                amount: 300,
                isIncome: false,
                categoryId: nil,
                accountId: nil
            )
        ])
        let useCase = GetExpenseUseCase(repository: mockRepo)

        let expense = useCase.execute()

        XCTAssertEqual(expense, 350)
    }
    
}

private final class MockTransactionRepository: TransactionRepository {
    private var transactions: [Transaction]

    init(transactions: [Transaction]) {
        self.transactions = transactions
    }

    func fetchTransactions() -> [Transaction] {
        transactions
    }

    func addTransaction(_ transaction: Transaction) {
        transactions.append(transaction)
    }

    func deleteTransaction(id: UUID) {
        transactions.removeAll { $0.id == id }
    }

    func updateTransaction(_ transaction: Transaction) {
        guard let index = transactions.firstIndex(where: { $0.id == transaction.id }) else {
            return
        }
        transactions[index] = transaction
    }

    func clearCategory(id: UUID) {}

    func clearAccount(id: UUID) {}
}
