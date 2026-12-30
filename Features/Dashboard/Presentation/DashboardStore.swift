//
//  DashboardStore.swift
//  Finora
//

import Foundation
import Observation

@Observable
final class DashboardStore {
    private let getSummary = GetDashboardSummaryUseCase(
        repository: InMemoryDashboardRepository()
    )
    private let getBalance = GetBalanceUseCase(
        repository: SharedTransactionRepository.shared
    )
    private let getIncome = GetIncomeUseCase(
        repository: SharedTransactionRepository.shared
    )
    private let getExpense = GetExpenseUseCase(
        repository: SharedTransactionRepository.shared
    )
    
    private(set) var state = DashboardState(
        title: "Finora",
        subtitle: "",
        balanceText: "",
        incomeText: "",
        expenseText: ""
    )
    
    func send(_ intent: DashboardIntent) {
        switch intent {
        case .onAppear:
            let summary = getSummary.execute()
            let balance = getBalance.execute()
            let income = getIncome.execute()
            let expense = getExpense.execute()
            state = DashboardState(
                title: summary.title,
                subtitle: summary.subtitle,
                balanceText: balance.formatted(.number),
                incomeText: income.formatted(.number),
                expenseText: expense.formatted(.number)
            )
        }
    }
}
