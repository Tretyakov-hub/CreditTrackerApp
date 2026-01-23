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
            DashboardView() // <-- Ставим наш новый экран главным
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
                .preferredColorScheme(.dark) // Принудительно темная тема
        }
    }
}
