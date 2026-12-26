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
    @State private var title = ""
    @State private var amountText = ""
    @State private var isIncome = false
    @State private var errorMessage = ""

    var body: some View {
        VStack(spacing: FinoraSpacing.medium) {
            TextField("Title", text: $title)
            TextField("Amount", text: $amountText)
                .keyboardType(.decimalPad)
            Toggle("Income", isOn: $isIncome)

            Button("Add") {
                guard let amount = Decimal(string: amountText), !title.isEmpty else {
                    errorMessage = "Enter a title and a valid amount."
                    return
                }
                errorMessage = ""
                store.send(.add(title: title, amount: amount, isIncome: isIncome))
                title = ""
                amountText = ""
                isIncome = false
            }
            .font(FinoraFont.body)
            .foregroundStyle(FinoraColor.accent)
            
            if !errorMessage.isEmpty {
                Text(errorMessage)
                    .font(FinoraFont.body)
                    .foregroundStyle(FinoraColor.secondary)
            }
            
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
                    Text(transaction.amount, format: .number)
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
