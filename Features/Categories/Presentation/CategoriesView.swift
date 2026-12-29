//
//  CategoriesView.swift
//  Finora
//

import SwiftUI
import FinoraCore

struct CategoriesView: View {
    @State private var store = CategoriesStore()
    @State private var name = ""
    @State private var errorMessage = ""
    @State private var editingCategory: Category?

    var body: some View {
        VStack(spacing: FinoraSpacing.medium) {
            TextField("Name", text: $name)

            Button(editingCategory == nil ? "Add" : "Save") {
                let trimmed = name.trimmingCharacters(in: .whitespacesAndNewlines)
                guard !trimmed.isEmpty else {
                    errorMessage = "Enter a category name."
                    return
                }
                errorMessage = ""

                if let editingCategory {
                    store.send(
                        .update(
                            Category(id: editingCategory.id, name: trimmed)
                        )
                    )
                } else {
                    store.send(.add(name: trimmed))
                }

                clearForm()
            }
            .font(FinoraFont.body)
            .foregroundStyle(FinoraColor.accent)

            if editingCategory != nil {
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
                ForEach(store.state.categories) { category in
                    Text(category.name)
                        .font(FinoraFont.body)
                        .foregroundStyle(FinoraColor.accent)
                        .onTapGesture {
                            editingCategory = category
                            name = category.name
                            errorMessage = ""
                        }
                }
                .onDelete { indexSet in
                    for index in indexSet {
                        let id = store.state.categories[index].id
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
        editingCategory = nil
    }
}

#Preview {
    CategoriesView()
}
