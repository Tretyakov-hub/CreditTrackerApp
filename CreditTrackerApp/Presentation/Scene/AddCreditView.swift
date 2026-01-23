//
//  AddCreditView.swift
//  CreditTrackerApp
//
//  Created by Stepan Tretyakov on 23.01.2026.
//

import SwiftUI

struct AddCreditView: View {
    @Environment(\.dismiss) var dismiss
    @Environment(\.managedObjectContext) private var viewContext
    
    @StateObject private var manager = CreditManager()
    
    // Поля ввода
    @State private var name: String = ""
    @State private var amount: String = ""
    @State private var description: String = ""
    @State private var isNotifyOn: Bool = true
    
    // --- ЛОГИКА КАЛЬКУЛЯТОРА ---
    @State private var isAutoCalculate = true // Включен ли авто-расчет
    @State private var selectedMonths: Double = 12 // Срок (по умолчанию 12 мес)
    @State private var manualMonthlyPayment: String = "" // Если вводит сам
    
    // Вычисляемое поле: Ежемесячный платеж
    var calculatedMonthlyPayment: Double {
        let total = Double(amount.replacingOccurrences(of: ",", with: ".")) ?? 0
        if total == 0 { return 0 }
        return total / selectedMonths
    }
    
    // Итоговая строка платежа для сохранения
    var finalMonthlyPaymentString: String {
        if isAutoCalculate {
            return String(format: "%.2f", calculatedMonthlyPayment)
        } else {
            return manualMonthlyPayment
        }
    }
    // ---------------------------
    
    var body: some View {
        ZStack {
            Color.appBackground.ignoresSafeArea()
            
            VStack(spacing: 24) {
                // Хедер
                ZStack {
                    Text("Новый кредит")
                        .font(.cygreBlack(20))
                        .foregroundColor(.white)
                    HStack {
                        Spacer()
                        Button(action: { dismiss() }) {
                            Image(systemName: "chevron.down")
                                .font(.system(size: 20, weight: .bold))
                                .foregroundColor(.gray)
                                .padding(10)
                                .background(Color.white.opacity(0.1))
                                .clipShape(Circle())
                        }
                    }
                }
                .padding(.top, 20)
                .padding(.horizontal, 20)
                
                ScrollView {
                    VStack(spacing: 20) {
                        // 1. НАЗВАНИЕ
                        CustomInput(placeholder: "Название (iPhone, Ипотека...)", text: $name)
                        
                        // 2. ОБЩАЯ СУММА
                        CustomInput(placeholder: "Сумма долга (₽)", text: $amount)
                            .keyboardType(.decimalPad)
                        
                        // 3. ПЕРЕКЛЮЧАТЕЛЬ: Калькулятор или Вручную
                        Picker("", selection: $isAutoCalculate) {
                            Text("Рассчитать срок").tag(true)
                            Text("Ввести вручную").tag(false)
                        }
                        .pickerStyle(.segmented)
                        .padding(.vertical, 5)
                        
                        if isAutoCalculate {
                            // --- РЕЖИМ КАЛЬКУЛЯТОРА ---
                            VStack(spacing: 10) {
                                HStack {
                                    Text("Срок кредита:")
                                        .foregroundColor(.gray)
                                    Spacer()
                                    Text("\(Int(selectedMonths)) мес.")
                                        .font(.cygreBlack(18))
                                        .foregroundColor(.cardYellow)
                                }
                                
                                // Ползунок от 1 до 60 месяцев (5 лет)
                                Slider(value: $selectedMonths, in: 1...60, step: 1)
                                    .accentColor(.cardYellow)
                                
                                // Результат расчета
                                HStack {
                                    Text("Платеж в месяц:")
                                        .foregroundColor(.gray)
                                    Spacer()
                                    Text(formatCurrency(calculatedMonthlyPayment))
                                        .font(.cygreBlack(24))
                                        .foregroundColor(.white)
                                }
                                .padding(.top, 10)
                                .padding(.bottom, 10)
                                .background(Color.white.opacity(0.05))
                                .cornerRadius(12)
                            }
                            .padding()
                            .background(Color.white.opacity(0.05))
                            .cornerRadius(20)
                            
                        } else {
                            // --- РЕЖИМ ВРУЧНУЮ ---
                            CustomInput(placeholder: "Ежемесячный платеж (₽)", text: $manualMonthlyPayment)
                                .keyboardType(.decimalPad)
                        }
                        
                        // 4. ОПИСАНИЕ
                        ZStack(alignment: .topLeading) {
                            if description.isEmpty {
                                Text("Заметки...")
                                    .foregroundColor(.gray)
                                    .padding(16)
                            }
                            TextEditor(text: $description)
                                .scrollContentBackground(.hidden)
                                .background(Color.white)
                                .cornerRadius(20)
                                .foregroundColor(.black)
                                .frame(height: 100)
                        }
                        
                        // 5. ТУМБЛЕР УВЕДОМЛЕНИЙ
                        Toggle(isOn: $isNotifyOn) {
                            Text("Напоминать о платеже")
                                .foregroundColor(.white)
                        }
                        .tint(.cardYellow)
                        .padding(.vertical, 5)
                    }
                    .padding(.horizontal, 20)
                }
                
                // КНОПКА СОХРАНИТЬ
                Button(action: {
                    manager.addPayment(
                        context: viewContext,
                        title: name,
                        totalAmount: amount,
                        monthlyPayment: finalMonthlyPaymentString, // Берем или расчет, или ввод
                        notes: description,
                        isRecurring: true,
                        isNotify: isNotifyOn
                    )
                    dismiss()
                }) {
                    Text("Создать")
                        .font(.cygreBlack(16))
                        .foregroundColor(.black)
                        .frame(maxWidth: .infinity)
                        .frame(height: 56)
                        .background(Color.cardYellow)
                        .cornerRadius(28)
                }
                .disabled(name.isEmpty || amount.isEmpty)
                .opacity(name.isEmpty || amount.isEmpty ? 0.5 : 1)
                .padding(.horizontal, 20)
                .padding(.bottom, 10)
            }
        }
    }
    
    func formatCurrency(_ value: Double) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.maximumFractionDigits = 0
        formatter.groupingSeparator = " "
        return (formatter.string(from: NSNumber(value: value)) ?? "0") + " ₽"
    }
}

// CustomInput (как и был)
struct CustomInput: View {
    let placeholder: String
    @Binding var text: String
    
    var body: some View {
        TextField(placeholder, text: $text)
            .padding(.horizontal, 20)
            .frame(height: 56)
            .background(Color.white)
            .cornerRadius(28)
            .foregroundColor(.black)
            .colorScheme(.light)
    }
}
