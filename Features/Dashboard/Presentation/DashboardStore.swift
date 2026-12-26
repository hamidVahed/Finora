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
    private(set) var state = DashboardState(
        title: "Finora",
        subtitle: ""
    )

    func send(_ intent: DashboardIntent) {
        switch intent {
        case .onAppear:
            state = DashboardState(
                title: "Finora",
                subtitle: "مدیریت مالی شخصی"
            )
        }
    }
}
