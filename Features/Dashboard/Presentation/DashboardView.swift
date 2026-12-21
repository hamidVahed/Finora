//
//  DashboardView.swift
//  Finora
//
//  Created by hamid Vahed on 12/21/26.
//

import SwiftUI
import FinoraCore

struct DashboardView: View {
    let state = DashboardState(
        title: "Finora",
        subtitle: "مدیریت مالی شخصی"
    )

    var body: some View {
        VStack(spacing: FinoraSpacing.medium) {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(FinoraColor.accent)
            Text(state.title)
                .font(FinoraFont.title)
                .foregroundStyle(FinoraColor.accent)
            Text(state.subtitle)
                .font(FinoraFont.body)
                .foregroundStyle(FinoraColor.secondary)
        }
        .padding(FinoraSpacing.large)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(FinoraColor.background)
    }
}

#Preview {
    DashboardView()
}
