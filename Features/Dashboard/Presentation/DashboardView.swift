//
//  DashboardView.swift
//  Finora
//
//  Created by hamid Vahed on 12/21/26.
//

import SwiftUI
import FinoraCore

struct DashboardView: View {
    @State private var store = DashboardStore()

    var body: some View {
            VStack(spacing: FinoraSpacing.medium) {
                Image(systemName: "globe")
                    .imageScale(.large)
                    .foregroundStyle(FinoraColor.accent)
                Text(store.state.title)
                    .font(FinoraFont.title)
                    .foregroundStyle(FinoraColor.accent)
                Text(store.state.subtitle)
                    .font(FinoraFont.body)
                    .foregroundStyle(FinoraColor.secondary)
                Text(store.state.balanceText)
                    .font(FinoraFont.title)
                    .foregroundStyle(FinoraColor.accent)
            }
            .padding(FinoraSpacing.large)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(FinoraColor.background)
            .onAppear {
                store.send(.onAppear)
            }
        }
}

#Preview {
    DashboardView()
}
