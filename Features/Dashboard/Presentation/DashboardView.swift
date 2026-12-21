//
//  DashboardView.swift
//  Finora
//
//  Created by hamid Vahed on 12/21/26.
//

import SwiftUI
import FinoraCore

struct DashboardView: View {
    var body: some View {
        VStack(spacing: FinoraSpacing.medium) {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(FinoraColor.accent)
            Text("Finora")
                .font(FinoraFont.title)
                .foregroundStyle(FinoraColor.accent)
            Text("مدیریت مالی شخصی")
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
