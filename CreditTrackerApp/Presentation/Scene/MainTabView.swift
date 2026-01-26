//
//  MainTabView.swift
//  CreditTrackerApp
//
//  Created by Stepan Tretyakov on 23.01.2026.
//

import SwiftUI

import SwiftUI

struct MainTabView: View {
    init() {
        UITabBar.appearance().unselectedItemTintColor = UIColor.gray
        UITabBar.appearance().backgroundImage = UIImage()
        UITabBar.appearance().backgroundColor = UIColor.systemBackground.withAlphaComponent(0.05)
    }
    
    var body: some View {
        TabView {
            // 1. Главная
            DashboardView()
                .tabItem {
                    Image(systemName: "house.fill")
                    Text("Главная")
                }
            
            // 2. Календарь (НОВОЕ)
            CalendarView()
                .tabItem {
                    Image(systemName: "calendar")
                    Text("Календарь")
                }
            
            // 3. История
            HistoryView()
                .tabItem {
                    Image(systemName: "clock.fill")
                    Text("История")
                }
        }
        .accentColor(Color.cardYellow)
    }
}
