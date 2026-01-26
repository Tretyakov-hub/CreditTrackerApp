//
//  NotificationManager.swift
//  CreditTrackerApp
//
//  Created by Stepan Tretyakov on 23.01.2026.
//

import Foundation
import UserNotifications
import SwiftUI

class NotificationManager {
    static let shared = NotificationManager()
    
    // 1. Запрос разрешения (показывает окно "Разрешить уведомления?")
    func requestPermission() {
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .badge, .sound]) { success, error in
            if success {
                print("🔔 Уведомления разрешены!")
            } else if let error = error {
                print("❌ Ошибка прав: \(error.localizedDescription)")
            }
        }
    }
    
    // 2. Создание напоминания
    func scheduleNotification(for creditID: UUID, title: String, date: Date, amount: Double) {
        // Контент уведомления
        let content = UNMutableNotificationContent()
        content.title = "Напоминание о платеже"
        content.body = "Пора платить по кредиту '\(title)': \(formatCurrency(amount))"
        content.sound = .default
        
        // --- ЛОГИКА ВРЕМЕНИ (ТРИГГЕР) ---
        // Берем день месяца, когда был создан кредит (например, 24-е число)
        let day = Calendar.current.component(.day, from: date)
        
        // Настраиваем повтор: Каждый месяц в этот день в 10:00 утра
        var dateComponents = DateComponents()
        dateComponents.day = day
        dateComponents.hour = 10
        dateComponents.minute = 00
        
        let trigger = UNCalendarNotificationTrigger(dateMatching: dateComponents, repeats: true)
        
        // Создаем запрос (используем ID кредита, чтобы потом можно было отменить конкретно его)
        let request = UNNotificationRequest(identifier: creditID.uuidString, content: content, trigger: trigger)
        
        // Добавляем в систему
        UNUserNotificationCenter.current().add(request) { error in
            if let error = error {
                print("❌ Не удалось создать уведомление: \(error)")
            } else {
                print("⏰ Напоминание установлено на \(day)-е число каждого месяца")
            }
        }
    }
    
    // 3. Отмена уведомления (если удалили кредит)
    func removeNotification(id: UUID) {
        UNUserNotificationCenter.current().removePendingNotificationRequests(withIdentifiers: [id.uuidString])
        print("🔕 Уведомление отключено для ID: \(id)")
    }
    
    // Вспомогательная для денег
    private func formatCurrency(_ value: Double) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.groupingSeparator = " "
        return (formatter.string(from: NSNumber(value: value)) ?? "0") + " ₽"
    }
}
