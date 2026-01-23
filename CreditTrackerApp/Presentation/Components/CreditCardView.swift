//
//  CreditCardView.swift
//  CreditTrackerApp
//
//  Created by Stepan Tretyakov on 23.01.2026.
//

import SwiftUI

struct CreditCardView: View {
    // Принимаем весь объект кредита, чтобы следить за изменениями
    @ObservedObject var item: CreditEntity
    
    let themeColor: Color // Базовый цвет (розовый/зеленый)
    
    // --- ЛОГИКА СТАТУСОВ ---
    
    // 1. День платежа (например, 15-е число)
    var paymentDay: Int {
        let calendar = Calendar.current
        let day = calendar.component(.day, from: item.date ?? Date())
        return day
    }
    
    // 2. Оплачено ли в этом месяце?
    var isPaidThisMonth: Bool {
        guard let lastPay = item.lastPaymentDate else { return false }
        let calendar = Calendar.current
        return calendar.isDate(lastPay, equalTo: Date(), toGranularity: .month)
    }
    
    // 3. Просрочено ли?
    var isOverdue: Bool {
        if item.totalAmount <= 0 { return false } // Долг закрыт - не просрочено
        if isPaidThisMonth { return false }       // Платил - не просрочено
        
        let dayToday = Calendar.current.component(.day, from: Date())
        // Если сегодня число больше, чем день платежа -> ПРОСРОЧКА
        return dayToday > paymentDay
    }
    
    // 4. Какой цвет фона выбрать?
    var actualBackgroundColor: Color {
        if item.totalAmount <= 0 { return Color.gray.opacity(0.3) } // Закрыт
        if isOverdue { return .cardPink } // КРАСНЫЙ (из файла Color+Ext)
        if isPaidThisMonth { return .cardGreen } // ЗЕЛЕНЫЙ (из файла Color+Ext)
        return themeColor // Стандартный цвет
    }
    
    // 5. Текст статуса
    var statusText: String {
        if item.totalAmount <= 0 { return "Закрыт" }
        if isPaidThisMonth { return "Оплачено в этом месяце" }
        if isOverdue { return "ПРОСРОЧЕНО!" }
        return "Оплата \(paymentDay)-го числа"
    }
    
    // -----------------------

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            // ВЕРХНЯЯ ЧАСТЬ
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 4) {
                    Text(item.title ?? "Кредит")
                        .font(.cygreBlack(20))
                        // Если красный фон - текст белый, иначе черный
                        .foregroundColor(isOverdue ? .white : .black)
                    
                    Text("\(formatCurrency(item.totalAmount)) / Остаток")
                        .font(.cygreRegular(14))
                        .foregroundColor(isOverdue ? .white.opacity(0.8) : .black.opacity(0.6))
                }
                Spacer()
                
                // ИКОНКА СПРАВА
                if item.totalAmount <= 0 || isPaidThisMonth {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundColor(isOverdue ? .white : .black.opacity(0.2))
                        .font(.system(size: 24))
                } else if isOverdue {
                    Image(systemName: "exclamationmark.triangle.fill")
                        .foregroundColor(.white)
                        .font(.system(size: 24))
                } else {
                    Image(systemName: "chart.pie.fill")
                        .foregroundColor(.black.opacity(0.2))
                        .font(.system(size: 24))
                }
            }
            
            Spacer()
            
            // ПЛАШКА СТАТУСА
            Text(statusText)
                .font(.cygreBlack(13))
                .foregroundColor(isOverdue ? .white : .black.opacity(0.5))
                .padding(.vertical, 4)
                .padding(.horizontal, 8)
                .background(isOverdue ? Color.white.opacity(0.2) : Color.clear)
                .cornerRadius(8)
            
            // НИЖНЯЯ ЧАСТЬ
            HStack {
                VStack(alignment: .leading) {
                    Text("\(formatCurrency(item.monthlyPayment)) / Мес")
                        .font(.cygreBlack(16))
                        .foregroundColor(isOverdue ? .white : .black)
                }
                
                Spacer()
                
                Text("Подробнее")
                    .font(.cygreRegular(14))
                    .foregroundColor(isOverdue ? .white : .black)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 10)
                    .background(Color.white.opacity(0.5))
                    .cornerRadius(20)
            }
        }
        .padding(20)
        .frame(height: 220)
        .background(actualBackgroundColor) // Динамический цвет
        .cornerRadius(30)
        .animation(.easeInOut, value: isOverdue) // Плавная смена цвета
    }
    
    private func formatCurrency(_ value: Double) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.groupingSeparator = " "
        return (formatter.string(from: NSNumber(value: value)) ?? "0") + " ₽"
    }
}
