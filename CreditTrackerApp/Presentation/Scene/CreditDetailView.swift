//
//  CreditDetailView.swift
//  CreditTrackerApp
//
//  Created by Stepan Tretyakov on 23.01.2026.
//

import Foundation
import SwiftUI
internal import CoreData

struct CreditDetailView: View {
    // Принимаем данные конкретного кредита
    @ObservedObject var item: CreditEntity
    
    @Environment(\.managedObjectContext) var viewContext
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        ZStack {
            Color.appBackground.ignoresSafeArea()
            
            VStack(spacing: 24) {
                // --- НАВИГАЦИЯ (Кнопка назад и мусорка) ---
                HStack {
                    Button(action: { dismiss() }) {
                        Image(systemName: "chevron.left")
                            .font(.system(size: 20, weight: .bold))
                            .foregroundColor(.white)
                    }
                    Spacer()
                    Text("Детали платежа")
                        .font(.cygreBlack(18))
                        .foregroundColor(.white)
                    Spacer()
                    Button(action: deleteItem) {
                        Image(systemName: "trash")
                            .font(.system(size: 20))
                            .foregroundColor(.red)
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 10)
                
                // --- ГЛАВНАЯ ЦИФРА (СУММА) ---
                VStack(spacing: 8) {
                    Text(formatCurrency(item.totalAmount))
                        .font(.cygreBlack(36))
                        .foregroundColor(.white)
                    
                    Text(item.title ?? "Без названия")
                        .font(.cygreRegular(16))
                        .foregroundColor(.gray)
                }
                .padding(.top, 20)
                
                // --- ИНФО-ПЛАШКИ ---
                HStack(spacing: 12) {
                    InfoPill(icon: "banknote", text: "Платеж: \(formatCurrency(item.monthlyPayment))")
                    if item.isRecurring {
                        InfoPill(icon: "repeat", text: "Ежемесячно")
                    } else {
                        InfoPill(icon: "checkmark.circle", text: "Разово")
                    }
                }
                
                // --- ОПИСАНИЕ ---
                if let notes = item.notes, !notes.isEmpty {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("ОПИСАНИЕ")
                            .font(.caption)
                            .foregroundColor(.gray)
                            .padding(.leading, 4)
                        
                        Text(notes)
                            .font(.cygreRegular(16))
                            .foregroundColor(.white)
                            .padding()
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(Color.white.opacity(0.1))
                            .cornerRadius(16)
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 20)
                }
                
                Spacer()
                
                // --- КНОПКА ЗАКРЫТЬ ---
                Button(action: { dismiss() }) {
                    Text("Закрыть")
                        .font(.cygreBlack(16))
                        .foregroundColor(.black)
                        .frame(maxWidth: .infinity)
                        .frame(height: 56)
                        .background(Color.cardYellow)
                        .cornerRadius(28)
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 20)
            }
        }
        .navigationBarHidden(true)
    }
    
    // Логика удаления
    private func deleteItem() {
        viewContext.delete(item)
        try? viewContext.save()
        dismiss()
    }
    
    // Форматирование денег
    private func formatCurrency(_ value: Double) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.groupingSeparator = " "
        return (formatter.string(from: NSNumber(value: value)) ?? "0") + " ₽"
    }
}

// Вспомогательный компонент для плашек
struct InfoPill: View {
    let icon: String
    let text: String
    
    var body: some View {
        HStack(spacing: 6) {
            Image(systemName: icon)
            Text(text)
        }
        .font(.cygreRegular(14))
        .foregroundColor(.white)
        .padding(.horizontal, 16)
        .padding(.vertical, 10)
        .background(Color.white.opacity(0.1))
        .cornerRadius(20)
    }
}
