//
//  CreditManager.swift
//  CreditTrackerApp
//
//  Created by Stepan Tretyakov on 23.01.2026.
//

import Foundation
internal import CoreData
import SwiftUI
import Combine // <--- ЭТО ВАЖНО для ObservableObject

class CreditManager: ObservableObject {
    
    // Доступ к базе данных
    let context = PersistenceController.shared.container.viewContext
    
    // Метод добавления
    func addPayment(
        title: String,
        totalAmount: String,
        monthlyPayment: String,
        notes: String,
        isRecurring: Bool,
        isNotify: Bool
    ) {
        print("🟢 Старт сохранения: \(title)")
        
        // Защита от запятых (10,5 -> 10.5)
        let cleanTotal = totalAmount.replacingOccurrences(of: ",", with: ".")
        let cleanMonthly = monthlyPayment.replacingOccurrences(of: ",", with: ".")
        
        let newItem = CreditEntity(context: context)
        newItem.id = UUID()
        newItem.title = title
        newItem.notes = notes
        newItem.date = Date()
        newItem.isRecurring = isRecurring
        newItem.isNotifyOn = isNotify
        
        newItem.totalAmount = Double(cleanTotal) ?? 0.0
        newItem.monthlyPayment = Double(cleanMonthly) ?? 0.0
        
        saveContext()
    }
    
    // Метод сохранения
    private func saveContext() {
        do {
            try context.save()
            print("✅ Сохранено!")
        } catch {
            print("❌ Ошибка сохранения: \(error)")
        }
    }
    
    // Метод удаления
    func delete(_ item: CreditEntity) {
        context.delete(item)
        saveContext()
    }
}
