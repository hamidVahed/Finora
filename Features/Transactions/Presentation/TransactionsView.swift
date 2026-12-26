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

    var body: some View {
        VStack(spacing: FinoraSpacing.medium) {
            TextField("عنوان", text: $title)
            TextField("مبلغ", text: $amountText)
            Toggle("درآمد", isOn: $isIncome)

            Button("ثبت") {
                guard let amount = Decimal(string: amountText), !title.isEmpty else {
                    return
                }
                store.send(.add(title: title, amount: amount, isIncome: isIncome))
                title = ""
                amountText = ""
                isIncome = false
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
