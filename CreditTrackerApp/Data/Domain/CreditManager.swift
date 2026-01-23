//
//  CreditManager.swift
//  CreditTrackerApp
//
//  Created by Stepan Tretyakov on 23.01.2026.
//

import Foundation
internal import CoreData
import SwiftUI
import Combine

class CreditManager: ObservableObject {
    
    // ВНИМАНИЕ: Тут НЕ должно быть строки "let context = ..."
    // Мы получаем контекст только внутри функции addPayment
    
    func addPayment(
        context: NSManagedObjectContext, // <--- Важный аргумент
        title: String,
        totalAmount: String,
        monthlyPayment: String,
        notes: String,
        isRecurring: Bool,
        isNotify: Bool
    ) {
        // ... (твой код конвертации) ...
        
        let newItem = CreditEntity(context: context)
        // ... (заполнение полей) ...
        
        saveContext(context)
    }
    
    private func saveContext(_ context: NSManagedObjectContext) {
        do {
            try context.save()
            print("✅ Сохранено!")
        } catch {
            print("❌ Ошибка сохранения: \(error)")
        }
    }
    
    func delete(_ item: CreditEntity, context: NSManagedObjectContext) {
        context.delete(item)
        saveContext(context)
    }
}
