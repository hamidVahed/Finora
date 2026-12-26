//
//  GetDashboardSummaryUseCase.swift
//  Finora
//
//  Created by hamid Vahed on 12/26/26.
//

struct GetDashboardSummaryUseCase {
    func execute() -> DashboardSummary {
        DashboardSummary(
            title: "Finora",
            subtitle: "مدیریت مالی شخصی"
        )
    }
}
