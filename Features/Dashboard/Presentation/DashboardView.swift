//
//  DashboardView.swift
//  Finora
//

import SwiftUI
import FinoraCore

struct DashboardView: View {
    @State private var store = DashboardStore()

    var body: some View {
        VStack(spacing: FinoraSpacing.medium) {
            Text(store.state.title)
                .font(FinoraFont.title)
                .foregroundStyle(FinoraColor.accent)
            Text(store.state.subtitle)
                .font(FinoraFont.body)
                .foregroundStyle(FinoraColor.secondary)
            Text(store.state.balanceText)
                .font(FinoraFont.title)
                .foregroundStyle(FinoraColor.accent)
            Text("Income \(store.state.incomeText)")
                .font(FinoraFont.body)
                .foregroundStyle(FinoraColor.accent)
            Text("Expense \(store.state.expenseText)")
                .font(FinoraFont.body)
                .foregroundStyle(FinoraColor.secondary)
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
