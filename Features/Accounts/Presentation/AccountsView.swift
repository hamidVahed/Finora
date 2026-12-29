//
//  AccountsView.swift
//  Finora
//

import SwiftUI
import FinoraCore

struct AccountsView: View {
    @State private var store = AccountsStore()
    @State private var name = ""
    @State private var errorMessage = ""
    @State private var editingAccount: Account?

    var body: some View {
        VStack(spacing: FinoraSpacing.medium) {
            TextField("Name", text: $name)

            Button(editingAccount == nil ? "Add" : "Save") {
                let trimmed = name.trimmingCharacters(in: .whitespacesAndNewlines)
                guard !trimmed.isEmpty else {
                    errorMessage = "Enter an account name."
                    return
                }
                errorMessage = ""

                if let editingAccount {
                    store.send(
                        .update(
                            Account(id: editingAccount.id, name: trimmed)
                        )
                    )
                } else {
                    store.send(.add(name: trimmed))
                }

                clearForm()
            }
            .font(FinoraFont.body)
            .foregroundStyle(FinoraColor.accent)

            if editingAccount != nil {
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
                ForEach(store.state.accounts) { account in
                    Text(account.name)
                        .font(FinoraFont.body)
                        .foregroundStyle(FinoraColor.accent)
                        .onTapGesture {
                            editingAccount = account
                            name = account.name
                            errorMessage = ""
                        }
                }
                .onDelete { indexSet in
                    for index in indexSet {
                        let id = store.state.accounts[index].id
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

    private func clearForm() {
        name = ""
        errorMessage = ""
        editingAccount = nil
    }
}

#Preview {
    AccountsView()
}
