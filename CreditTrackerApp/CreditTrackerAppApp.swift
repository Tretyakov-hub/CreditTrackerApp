//
//  CreditTrackerAppApp.swift
//  CreditTrackerApp
//
//  Created by Stepan Tretyakov on 17.01.2026.
//

import SwiftUI
import CoreData

@main
struct CreditTrackerAppApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
