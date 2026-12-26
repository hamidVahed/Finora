//
//  DashboardStore.swift
//  Finora
//
//  Created by hamid Vahed on 12/26/26.
//

import Foundation
import Observation

@Observable
final class DashboardStore {
    private let getSummary = GetDashboardSummaryUseCase(
        repository: InMemoryDashboardRepository()
    )

    private(set) var state = DashboardState(
        title: "Finora",
        subtitle: "",
        balanceText: ""
    )

    func send(_ intent: DashboardIntent) {
        switch intent {
        case .onAppear:
            let summary = getSummary.execute()
            state = DashboardState(
                title: summary.title,
                subtitle: summary.subtitle,
                balanceText: summary.balanceText
            )
        }
    }
}
