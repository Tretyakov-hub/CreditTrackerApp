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
    
    // Функция добавления с внешним контекстом
    func addPayment(
        context: NSManagedObjectContext,
        title: String,
        totalAmount: String,
        monthlyPayment: String,
        notes: String,
        isRecurring: Bool,
        isNotify: Bool
    ) {
        print("🟢 МЕНЕДЖЕР ПРИНЯЛ: \(title) | \(totalAmount)")
        
        // 1. Создаем объект
        let newItem = CreditEntity(context: context)
        newItem.id = UUID()
        // Если имя пустое, ставим заглушку
        newItem.title = title.isEmpty ? "Без названия" : title
        newItem.notes = notes
        newItem.date = Date()
        newItem.isRecurring = isRecurring
        newItem.isNotifyOn = isNotify
        
        // 2. Чистим цифры (заменяем запятые на точки)
        let cleanTotal = totalAmount.replacingOccurrences(of: ",", with: ".")
        let cleanMonthly = monthlyPayment.replacingOccurrences(of: ",", with: ".")
        
        // 3. Конвертируем
        newItem.totalAmount = Double(cleanTotal) ?? 0.0
        newItem.monthlyPayment = Double(cleanMonthly) ?? 0.0
        
        // 4. Сохраняем
        saveContext(context)
    }
    
    // Приватная функция сохранения
    private func saveContext(_ context: NSManagedObjectContext) {
        do {
            try context.save()
            print("✅ ДАННЫЕ УСПЕШНО ЗАПИСАНЫ В БАЗУ")
        } catch {
            print("❌ ОШИБКА Core Data: \(error)")
        }
    }
    
    // Функция удаления
    func delete(_ item: CreditEntity, context: NSManagedObjectContext) {
        context.delete(item)
        saveContext(context)
    }
}
