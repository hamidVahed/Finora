//
//  GetDashboardSummaryUseCase.swift
//  Finora
//
//  Created by hamid Vahed on 12/26/26.
//

struct GetDashboardSummaryUseCase {
    private let repository: DashboardRepository

    init(repository: DashboardRepository) {
        self.repository = repository
    }

    func execute() -> DashboardSummary {
        repository.fetchSummary()
    }
}
