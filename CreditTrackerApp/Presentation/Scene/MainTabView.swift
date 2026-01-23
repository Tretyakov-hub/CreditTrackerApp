//
//  MainTabView.swift
//  CreditTrackerApp
//
//  Created by Stepan Tretyakov on 23.01.2026.
//

import Foundation
import SwiftUI

struct MainTabView: View {
    // Настройка внешнего вида Таббара
    init() {
        // Делаем таббар черным
        UITabBar.appearance().backgroundColor = UIColor(Color.appBackground)
        UITabBar.appearance().barTintColor = UIColor(Color.appBackground)
        // Убираем прозрачность (чтобы контент не просвечивал некрасиво)
        UITabBar.appearance().isTranslucent = false
    }
    
    var body: some View {
        TabView {
            // Экран 1: Главная
            DashboardView()
                .tabItem {
                    Image(systemName: "house.fill")
                    Text("Главная")
                }
            
            // Экран 2: История
            HistoryView()
                .tabItem {
                    Image(systemName: "clock.arrow.circlepath")
                    Text("История")
                }
        }
        .accentColor(Color.cardYellow) // Активная иконка будет желтой
    }
}

#Preview {
    MainTabView()
}
