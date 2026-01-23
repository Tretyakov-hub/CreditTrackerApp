//
//  MainTabView.swift
//  CreditTrackerApp
//
//  Created by Stepan Tretyakov on 23.01.2026.
//

import SwiftUI

struct MainTabView: View {
    // Настраиваем цвета таббара при инициализации
    init() {
        // Черный фон таббара
        UITabBar.appearance().backgroundColor = UIColor(Color.appBackground)
        UITabBar.appearance().barTintColor = UIColor(Color.appBackground)
        // Делаем его непрозрачным, чтобы не просвечивало
        UITabBar.appearance().isTranslucent = false
        
        // Цвет неактивных иконок (серый)
        UITabBar.appearance().unselectedItemTintColor = UIColor.gray
    }
    
    var body: some View {
        TabView {
            // 1. Вкладка ГЛАВНАЯ
            DashboardView()
                .tabItem {
                    Image(systemName: "house.fill")
                    Text("Главная")
                }
            
            // 2. Вкладка ПЛАТЕЖИ (наш экран добавления)
            AddCreditView()
                .tabItem {
                    // Системная иконка рубля (или banknotes.fill)
                    Image(systemName: "rublesign.circle.fill")
                    Text("Платежи")
                }
            
            // 3. Вкладка ИСТОРИЯ
            HistoryView()
                .tabItem {
                    Image(systemName: "clock.fill")
                    Text("История")
                }
        }
        // Цвет АКТИВНОЙ иконки (наш желтый)
        .accentColor(Color.cardYellow)
    }
}

#Preview {
    MainTabView()
}
