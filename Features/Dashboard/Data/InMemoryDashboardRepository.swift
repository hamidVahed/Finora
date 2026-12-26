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
            subtitle: "مدیریت مالی شخصی",
            balanceText: "۱۲٬۵۰۰٬۰۰۰ تومان"
        )
    }
}
