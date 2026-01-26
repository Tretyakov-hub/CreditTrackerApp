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
    
    // --- 1. СОЗДАНИЕ КРЕДИТА (с датой) ---
    func addPayment(
        context: NSManagedObjectContext,
        title: String,
        totalAmount: String,
        monthlyPayment: String,
        notes: String,
        date: Date, // <--- Важный аргумент: дата оформления
        isRecurring: Bool,
        isNotify: Bool
    ) {
        let cleanTotal = totalAmount.replacingOccurrences(of: ",", with: ".")
        let cleanMonthly = monthlyPayment.replacingOccurrences(of: ",", with: ".")
        
        let newItem = CreditEntity(context: context)
        let newID = UUID()
        newItem.id = newID
        newItem.title = title.isEmpty ? "Без названия" : title
        newItem.notes = notes
        newItem.date = date // Записываем выбранную дату (вчера/год назад)
        newItem.isRecurring = isRecurring
        newItem.isNotifyOn = isNotify
        
        newItem.totalAmount = Double(cleanTotal) ?? 0.0
        newItem.monthlyPayment = Double(cleanMonthly) ?? 0.0
        
        // При создании считаем, что платежей еще не было
        newItem.lastPaymentDate = nil
        
        // Уведомления
        if isNotify {
            NotificationManager.shared.scheduleNotification(
                for: newID,
                title: newItem.title ?? "Кредит",
                date: date,
                amount: newItem.monthlyPayment
            )
        }
        
        saveContext(context)
    }
    
    // --- 2. ВНЕСЕНИЕ ПЛАТЕЖА ---
    func makePayment(item: CreditEntity, context: NSManagedObjectContext) {
        // Уменьшаем долг
        let newAmount = item.totalAmount - item.monthlyPayment
        item.totalAmount = max(0, newAmount)
        
        // ЗАПОМИНАЕМ СЕГОДНЯШНЮЮ ДАТУ (как дату последнего платежа)
        item.lastPaymentDate = Date()
        
        saveContext(context)
    }
    
    // --- 3. ПОЛНОЕ ПОГАШЕНИЕ ---
    func payOffFull(item: CreditEntity, context: NSManagedObjectContext) {
        item.totalAmount = 0
        item.lastPaymentDate = Date()
        
        // Удаляем уведомление, так как долг закрыт
        if let id = item.id {
            NotificationManager.shared.removeNotification(id: id)
        }
        
        saveContext(context)
    }
    
    // --- ВСПОМОГАТЕЛЬНЫЕ ---
    private func saveContext(_ context: NSManagedObjectContext) {
        try? context.save()
    }
    
    func delete(_ item: CreditEntity, context: NSManagedObjectContext) {
        if let id = item.id {
            NotificationManager.shared.removeNotification(id: id)
        }
        context.delete(item)
        saveContext(context)
    }
}
