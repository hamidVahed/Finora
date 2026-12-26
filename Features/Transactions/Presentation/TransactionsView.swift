//
//  TransactionsView.swift
//  Finora
//
//  Created by hamid Vahed on 12/26/26.
//

import SwiftUI
import FinoraCore

struct TransactionsView: View {
    @State private var store = TransactionsStore()

    var body: some View {
        VStack(spacing: FinoraSpacing.medium) {
            Button("افزودن نمونه") {
                store.send(.addSample)
            }
            .font(FinoraFont.body)
            .foregroundStyle(FinoraColor.accent)

            List(store.state.transactions) { transaction in
                HStack {
                    Text(transaction.title)
                        .font(FinoraFont.body)
                        .foregroundStyle(FinoraColor.accent)
                    Spacer()
                    if transaction.isIncome {
                        Text("+")
                            .foregroundStyle(FinoraColor.accent)
                    } else {
                        Text("-")
                            .foregroundStyle(FinoraColor.secondary)
                    }
                    Text("\(transaction.amount)")
                        .font(FinoraFont.body)
                        .foregroundStyle(FinoraColor.secondary)
                }
            }
            .scrollContentBackground(.hidden)
        }
        .padding(FinoraSpacing.medium)
        .background(FinoraColor.background)
        .onAppear {
            store.send(.onAppear)
        }
    }
}

#Preview {
    TransactionsView()
}
