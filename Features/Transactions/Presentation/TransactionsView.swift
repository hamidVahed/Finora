//
//  TransactionsView.swift
//  Finora
//

import SwiftUI
import FinoraCore

struct TransactionsView: View {
    @State private var store = TransactionsStore()
    @State private var title = ""
    @State private var amountText = ""
    @State private var isIncome = false
    @State private var errorMessage = ""
    @State private var editingTransaction: Transaction?
    @State private var selectedCategoryId: UUID?
    @State private var selectedAccountId: UUID?

    var body: some View {
        VStack(spacing: FinoraSpacing.medium) {
            TextField("Title", text: $title)
            TextField("Amount", text: $amountText)
                .keyboardType(.decimalPad)
            Toggle("Income", isOn: $isIncome)

            Picker("Category", selection: $selectedCategoryId) {
                Text("None").tag(UUID?.none)
                ForEach(store.state.categories) { category in
                    Text(category.name).tag(Optional(category.id))
                }
            }

            Picker("Account", selection: $selectedAccountId) {
                Text("None").tag(UUID?.none)
                ForEach(store.state.accounts) { account in
                    Text(account.name).tag(Optional(account.id))
                }
            }

            Button(editingTransaction == nil ? "Add" : "Save") {
                guard let amount = Decimal(string: amountText), !title.isEmpty else {
                    errorMessage = "Enter a title and a valid amount."
                    return
                }
                errorMessage = ""

                if let editingTransaction {
                    store.send(
                        .update(
                            Transaction(
                                id: editingTransaction.id,
                                title: title,
                                amount: amount,
                                isIncome: isIncome,
                                categoryId: selectedCategoryId,
                                accountId: selectedAccountId
                            )
                        )
                    )
                } else {
                    store.send(
                        .add(
                            title: title,
                            amount: amount,
                            isIncome: isIncome,
                            categoryId: selectedCategoryId,
                            accountId: selectedAccountId
                        )
                    )
                }

                clearForm()
            }
            .font(FinoraFont.body)
            .foregroundStyle(FinoraColor.accent)

            if editingTransaction != nil {
                Button("Cancel") {
                    clearForm()
                }
                .font(FinoraFont.body)
                .foregroundStyle(FinoraColor.secondary)
            }

            if !errorMessage.isEmpty {
                Text(errorMessage)
                    .font(FinoraFont.body)
                    .foregroundStyle(FinoraColor.secondary)
            }

            List {
                ForEach(store.state.transactions) { transaction in
                    HStack {
                        VStack(alignment: .leading) {
                            Text(transaction.title)
                                .font(FinoraFont.body)
                                .foregroundStyle(FinoraColor.accent)
                            if let categoryName = categoryName(for: transaction.categoryId) {
                                Text(categoryName)
                                    .font(FinoraFont.body)
                                    .foregroundStyle(FinoraColor.secondary)
                            }
                            if let accountName = accountName(for: transaction.accountId) {
                                Text(accountName)
                                    .font(FinoraFont.body)
                                    .foregroundStyle(FinoraColor.secondary)
                            }
                        }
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
                    .onTapGesture {
                        editingTransaction = transaction
                        title = transaction.title
                        amountText = "\(transaction.amount)"
                        isIncome = transaction.isIncome
                        selectedCategoryId = transaction.categoryId
                        selectedAccountId = transaction.accountId
                        errorMessage = ""
                    }
                }
                .onDelete { indexSet in
                    for index in indexSet {
                        let id = store.state.transactions[index].id
                        store.send(.delete(id: id))
                    }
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

    private func categoryName(for categoryId: UUID?) -> String? {
        guard let categoryId else {
            return nil
        }
        return store.state.categories.first { $0.id == categoryId }?.name
    }

    private func accountName(for accountId: UUID?) -> String? {
        guard let accountId else {
            return nil
        }
        return store.state.accounts.first { $0.id == accountId }?.name
    }

    private func clearForm() {
        title = ""
        amountText = ""
        isIncome = false
        selectedCategoryId = nil
        selectedAccountId = nil
        errorMessage = ""
        editingTransaction = nil
    }
}

#Preview {
    TransactionsView()
}
