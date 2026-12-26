//
//  InMemoryDashboardRepository.swift
//  Finora
//
//  Created by hamid Vahed on 12/26/26.
//

struct InMemoryDashboardRepository: DashboardRepository {
    func fetchSummary() -> DashboardSummary {
        DashboardSummary(
            title: "Finora",
            subtitle: "Personal finance",
            balanceText: "12,500,000"
        )
    }
}
