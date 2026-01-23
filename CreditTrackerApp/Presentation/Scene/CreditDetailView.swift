//
//  CreditDetailView.swift
//  CreditTrackerApp
//
//  Created by Stepan Tretyakov on 23.01.2026.
//

import SwiftUI

struct CreditDetailView: View {
    @ObservedObject var item: CreditEntity
    @Environment(\.managedObjectContext) var viewContext
    @Environment(\.dismiss) var dismiss
    
    // Подключаем менеджер для операций оплаты
    @StateObject private var manager = CreditManager()
    
    // Анимация
    @State private var showSuccessAlert = false
    
    var body: some View {
        ZStack {
            Color.appBackground.ignoresSafeArea()
            
            VStack(spacing: 24) {
                // НАВИГАЦИЯ
                HStack {
                    Button(action: { dismiss() }) {
                        Image(systemName: "chevron.left")
                            .font(.system(size: 20, weight: .bold))
                            .foregroundColor(.white)
                    }
                    Spacer()
                    Text("Детали")
                        .font(.cygreBlack(18))
                        .foregroundColor(.white)
                    Spacer()
                    Button(action: deleteItem) {
                        Image(systemName: "trash")
                            .foregroundColor(.red)
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 10)
                
                // ЦЕНТРАЛЬНАЯ СУММА
                VStack(spacing: 8) {
                    Text(formatCurrency(item.totalAmount))
                        .font(.cygreBlack(36))
                        // Зеленый если закрыт, иначе белый
                        .foregroundColor(item.totalAmount <= 0 ? .green : .white)
                    
                    Text(item.title ?? "Без названия")
                        .font(.cygreRegular(16))
                        .foregroundColor(.gray)
                }
                .padding(.top, 20)
                
                // ИНФО ПЛАШКИ
                HStack(spacing: 12) {
                    InfoPill(icon: "banknote", text: "Платеж: \(formatCurrency(item.monthlyPayment))")
                    InfoPill(icon: "calendar", text: item.isRecurring ? "Ежемесячно" : "Разово")
                }
                
                // ОПИСАНИЕ
                if let notes = item.notes, !notes.isEmpty {
                    Text(notes)
                        .font(.cygreRegular(14))
                        .foregroundColor(.gray)
                        .padding(.horizontal, 20)
                        .padding(.top, 10)
                }
                
                Spacer()
                
                // --- КНОПКИ УПРАВЛЕНИЯ ---
                VStack(spacing: 12) {
                    // Кнопка ВНЕСТИ ПЛАТЕЖ
                    Button(action: makePayment) {
                        HStack {
                            Text("Внести ежемесячный платеж")
                            if showSuccessAlert {
                                Image(systemName: "checkmark.circle.fill")
                            }
                        }
                        .font(.cygreBlack(16))
                        .foregroundColor(.black)
                        .frame(maxWidth: .infinity)
                        .frame(height: 56)
                        .background(item.totalAmount <= 0 ? Color.gray : Color.cardGreen)
                        .cornerRadius(28)
                    }
                    .disabled(item.totalAmount <= 0) // Если закрыт - не нажимается
                    
                    // Кнопка ПОГАСИТЬ ПОЛНОСТЬЮ
                    Button(action: payOffFull) {
                        Text("Погасить полностью")
                            .font(.cygreRegular(16))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .frame(height: 56)
                            .overlay(
                                RoundedRectangle(cornerRadius: 28)
                                    .stroke(Color.white.opacity(0.3), lineWidth: 1)
                            )
                    }
                    .disabled(item.totalAmount <= 0)
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 20)
            }
            
            // ВСПЛЫВАШКА "ОПЛАЧЕНО"
            if showSuccessAlert {
                VStack {
                    Image(systemName: "checkmark")
                        .font(.system(size: 40))
                        .foregroundColor(.white)
                    Text("Оплачено!")
                        .font(.cygreBlack(16))
                        .foregroundColor(.white)
                }
                .frame(width: 140, height: 140)
                .background(Color.black.opacity(0.8))
                .cornerRadius(20)
                .transition(.scale)
                .zIndex(100)
            }
        }
        .navigationBarHidden(true)
    }
    
    // ЛОГИКА ОПЛАТЫ
    private func makePayment() {
        manager.makePayment(item: item, context: viewContext)
        animateSuccess()
    }
    
    private func payOffFull() {
        manager.payOffFull(item: item, context: viewContext)
        animateSuccess()
    }
    
    private func animateSuccess() {
        withAnimation { showSuccessAlert = true }
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            withAnimation { showSuccessAlert = false }
        }
    }
    
    private func deleteItem() {
        manager.delete(item, context: viewContext)
        dismiss()
    }
    
    private func formatCurrency(_ value: Double) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.groupingSeparator = " "
        return (formatter.string(from: NSNumber(value: value)) ?? "0") + " ₽"
    }
}

struct InfoPill: View {
    let icon: String
    let text: String
    
    var body: some View {
        HStack(spacing: 6) {
            Image(systemName: icon)
            Text(text)
        }
        .font(.system(size: 14)) // или .cygreRegular(14)
        .foregroundColor(.white)
        .padding(.horizontal, 16)
        .padding(.vertical, 10)
        .background(Color.white.opacity(0.1))
        .cornerRadius(20)
    }
}
