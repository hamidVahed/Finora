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
                        Label("داشبورد", systemImage: "house")
                    }
                TransactionsView()
                    .tabItem {
                        Label("تراکنش‌ها", systemImage: "list.bullet")
                    }
            }
        }
    }
}
