//
//  MainTabView.swift
//  PaydayManager
//
//  Created by georgius on 11/01/26.
//

import SwiftUI

struct MainTabView: View {

    @State private var selectedTab: AppTab = .presence

    var body: some View {
        TabView(selection: $selectedTab) {

            // Standard Tab
            Tab("Presence", systemImage: "person.fill", value: .presence) {
                EmptyView()
            }

            // Standard Tab
            Tab("Summary", systemImage: "chart.bar.fill", value: .summary) {
                Text("Summary Feature")
            }

            // Standard Tab
            Tab("Settings", systemImage: "gearshape.fill", value: .settings) {
                Text("Settings Feature")
            }

            // Search Tab
            Tab(value: .search, role: .search) {
                Text("Search")
            }

        }
        .tabViewStyle(.sidebarAdaptable)
    }
}

enum AppTab: Hashable {
    case presence
    case summary
    case settings
    case search
}

#Preview {
    MainTabView()
}
