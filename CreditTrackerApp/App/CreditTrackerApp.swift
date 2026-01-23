//
//  CreditTrackerAppApp.swift
//  CreditTrackerApp
//
//  Created by Stepan Tretyakov on 17.01.2026.
//

import SwiftUI
internal import CoreData

@main
struct CreditTrackerApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            MainTabView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
                .preferredColorScheme(.dark)
                // --- ДОБАВЬ ЭТОТ БЛОК ---
                .onAppear {
                    // Запрашиваем права при старте приложения
                    NotificationManager.shared.requestPermission()
                    // Убираем красные наклейки (бейджи) с иконки при входе
                    UIApplication.shared.applicationIconBadgeNumber = 0
                }
                // ------------------------
        }
    }
}
