//
//  HistoryView.swift
//  CreditTrackerApp
//
//  Created by Stepan Tretyakov on 23.01.2026.
//

import SwiftUI
internal import CoreData

struct HistoryView: View {
    // ЗАПРОС К БАЗЕ ДАННЫХ
    @FetchRequest(
        sortDescriptors: [NSSortDescriptor(keyPath: \CreditEntity.date, ascending: false)],
        animation: .default)
    private var historyItems: FetchedResults<CreditEntity>
    
    var body: some View {
        NavigationView {
            ZStack {
                Color.appBackground.ignoresSafeArea()
                
                VStack(alignment: .leading) {
                    Text("История операций")
                        .font(.cygreBlack(30)) // Или .system(size: 30, weight: .bold)
                        .foregroundColor(.white)
                        .padding(.top, 20)
                        .padding(.horizontal, 20)
                    
                    if historyItems.isEmpty {
                        // Заглушка, если пусто
                        Spacer()
                        VStack(spacing: 12) {
                            Image(systemName: "doc.text.magnifyingglass")
                                .font(.system(size: 40))
                                .foregroundColor(.gray)
                            Text("История пуста")
                                .foregroundColor(.gray)
                        }
                        .frame(maxWidth: .infinity)
                        Spacer()
                    } else {
                        // Список реальных данных
                        ScrollView {
                            VStack(spacing: 16) {
                                ForEach(historyItems) { item in
                                    HistoryRow(item: item)
                                }
                            }
                            .padding(20)
                        }
                    }
                }
            }
            .navigationBarHidden(true)
        }
    }
}

// Отдельная строка списка (Дизайн "Выписка")
struct HistoryRow: View {
    let item: CreditEntity
    
    var body: some View {
        HStack {
            // Иконка слева
            ZStack {
                Circle()
                    .fill(Color.white.opacity(0.1))
                    .frame(width: 44, height: 44)
                
                Image(systemName: item.isRecurring ? "arrow.triangle.2.circlepath" : "cart.fill")
                    .foregroundColor(.white)
                    .font(.system(size: 18))
            }
            
            // Название и дата
            VStack(alignment: .leading, spacing: 4) {
                Text(item.title ?? "Операция")
                    .font(.system(size: 16, weight: .medium)) // Или .cygreRegular
                    .foregroundColor(.white)
                
                Text(formatDate(item.date))
                    .font(.system(size: 12))
                    .foregroundColor(.gray)
            }
            
            Spacer()
            
            // Сумма
            Text("- \(formatCurrency(item.totalAmount))")
                .font(.system(size: 16, weight: .bold)) // Или .cygreBlack
                .foregroundColor(.white)
        }
        .padding()
        .background(Color.white.opacity(0.05)) // Легкая плашка
        .cornerRadius(16)
    }
    
    // Форматы
    func formatDate(_ date: Date?) -> String {
        guard let date = date else { return "" }
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "ru_RU")
        formatter.dateFormat = "d MMM yyyy" // Пример: 24 янв 2026
        return formatter.string(from: date)
    }
    
    func formatCurrency(_ value: Double) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.groupingSeparator = " "
        return (formatter.string(from: NSNumber(value: value)) ?? "0") + " ₽"
    }
}

#Preview {
    HistoryView()
}
