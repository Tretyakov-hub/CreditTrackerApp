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
    
    // ... (начало файла без изменений)
    
    func addPayment(
        context: NSManagedObjectContext,
        title: String,
        totalAmount: String,
        monthlyPayment: String,
        notes: String,
        isRecurring: Bool,
        isNotify: Bool
    ) {
        print("🟢 МЕНЕДЖЕР: Добавляем \(title)")
        
        let cleanTotal = totalAmount.replacingOccurrences(of: ",", with: ".")
        let cleanMonthly = monthlyPayment.replacingOccurrences(of: ",", with: ".")
        
        let newItem = CreditEntity(context: context)
        let newID = UUID() // Создаем ID заранее
        newItem.id = newID
        newItem.title = title.isEmpty ? "Без названия" : title
        newItem.notes = notes
        let creationDate = Date()
        newItem.date = creationDate
        newItem.isRecurring = isRecurring
        newItem.isNotifyOn = isNotify
        
        let monthlyAmountDouble = Double(cleanMonthly) ?? 0.0
        newItem.totalAmount = Double(cleanTotal) ?? 0.0
        newItem.monthlyPayment = monthlyAmountDouble
        
        // --- ЛОГИКА УВЕДОМЛЕНИЙ ---
        if isNotify {
            NotificationManager.shared.scheduleNotification(
                for: newID,
                title: newItem.title ?? "Кредит",
                date: creationDate,
                amount: monthlyAmountDouble
            )
        }
        
        saveContext(context)
    }
    
    // ... (функция saveContext без изменений)
    private func saveContext(_ context: NSManagedObjectContext) {
        do {
            try context.save()
            print("✅ Сохранено")
        } catch {
            print("❌ Ошибка: \(error)")
        }
    }
    
    // ОБНОВЛЕННАЯ ФУНКЦИЯ УДАЛЕНИЯ
    func delete(_ item: CreditEntity, context: NSManagedObjectContext) {
        // 1. Сначала удаляем уведомление, если оно было
        if let id = item.id {
            NotificationManager.shared.removeNotification(id: id)
        }
        
        // 2. Потом удаляем из базы
        context.delete(item)
        saveContext(context)
    }
}
