//
//  FinoraApp.swift
//  Finora
//
//  Created by hamid Vahed on 12/15/26.
//

import SwiftUI

@main
struct FinoraApp: App {
    var body: some Scene {
        WindowGroup {
            TabView {
                DashboardView()
                    .tabItem {
                        Label("Dashboard", systemImage: "house")
                    }
                TransactionsView()
                    .tabItem {
                        Label("Transactions", systemImage: "list.bullet")
                    }
                CategoriesView()
                    .tabItem {
                        Label("Categories", systemImage: "tag")
                    }
                AccountsView()
                    .tabItem {
                        Label("Accounts", systemImage: "creditcard")
                    }
            }
        }
    }
}
