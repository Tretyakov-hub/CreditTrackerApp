//
//  MainTabView.swift
//  CreditTrackerApp
//
//  Created by Stepan Tretyakov on 23.01.2026.
//

import SwiftUI

struct MainTabView: View {
    init() {
        // Настройка цветов таббара
        UITabBar.appearance().unselectedItemTintColor = UIColor.gray
        // Делаем фон прозрачным/блюр (системный стандарт)
        UITabBar.appearance().backgroundImage = UIImage()
        UITabBar.appearance().backgroundColor = UIColor.systemBackground.withAlphaComponent(0.05)
    }
    
    var body: some View {
        TabView {
            // 1. Вкладка ГЛАВНАЯ
            DashboardView()
                .tabItem {
                    Image(systemName: "house.fill")
                    Text("Главная")
                }
            
            // 2. Вкладка ИСТОРИЯ
            HistoryView()
                .tabItem {
                    Image(systemName: "clock.fill")
                    Text("История")
                }
        }
        .accentColor(Color.cardYellow) // Желтый цвет для активной вкладки
    }
}
