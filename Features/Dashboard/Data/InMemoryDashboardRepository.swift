//
//  InMemoryDashboardRepository.swift
//  Finora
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
