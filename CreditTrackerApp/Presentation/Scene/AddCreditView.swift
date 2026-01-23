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
    
    // --- ПОЛЯ ВВОДА ---
    @State private var name: String = ""
    @State private var amount: String = ""
    @State private var description: String = ""
    @State private var isNotifyOn: Bool = true
    @State private var startDate = Date() // Дата оформления кредита
    
    // --- ЛОГИКА КАЛЬКУЛЯТОРА ---
    @State private var isAutoCalculate = true // Режим: Калькулятор (true) или Вручную (false)
    @State private var selectedMonths: Double = 12 // Срок кредита (по умолчанию год)
    @State private var manualMonthlyPayment: String = "" // Для ручного ввода
    
    // Автоматический расчет платежа
    var calculatedMonthlyPayment: Double {
        // Меняем запятую на точку и превращаем в число
        let total = Double(amount.replacingOccurrences(of: ",", with: ".")) ?? 0
        if total == 0 { return 0 }
        return total / selectedMonths
    }
    
    // Итоговая строка платежа (выбираем между расчетом и ручным вводом)
    var finalMonthlyPaymentString: String {
        if isAutoCalculate {
            // Форматируем до 2 знаков (например "12500.50")
            return String(format: "%.2f", calculatedMonthlyPayment)
        } else {
            return manualMonthlyPayment
        }
    }
    
    var body: some View {
        ZStack {
            Color.appBackground.ignoresSafeArea()
            
            VStack(spacing: 0) {
                // --- ХЕДЕР (Заголовок + Кнопка закрыть) ---
                ZStack {
                    Text("Новый кредит")
                        .font(.cygreBlack(20))
                        .foregroundColor(.white)
                    
                    HStack {
                        Spacer()
                        // Кнопка закрыть (тянуть вниз)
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
                .padding(.bottom, 20)
                
                // --- ОСНОВНОЙ КОНТЕНТ (СКРОЛЛ) ---
                ScrollView {
                    VStack(spacing: 20) {
                        
                        // 1. ВЫБОР ДАТЫ (Когда взял кредит?)
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Дата оформления")
                                .foregroundColor(.gray)
                                .font(.caption)
                                .padding(.leading, 20)
                            
                            DatePicker("Дата старта", selection: $startDate, displayedComponents: .date)
                                .datePickerStyle(.compact)
                                .labelsHidden()
                                .colorScheme(.dark) // Чтобы календарь был темным
                                .padding(.horizontal, 20)
                                .frame(maxWidth: .infinity, alignment: .leading)
                        }
                        
                        // 2. НАЗВАНИЕ
                        CustomInput(placeholder: "Название (iPhone, Ипотека...)", text: $name)
                        
                        // 3. ОБЩАЯ СУММА
                        CustomInput(placeholder: "Сумма долга (₽)", text: $amount)
                            .keyboardType(.decimalPad)
                        
                        // 4. ПЕРЕКЛЮЧАТЕЛЬ: Калькулятор <-> Вручную
                        Picker("", selection: $isAutoCalculate) {
                            Text("Рассчитать срок").tag(true)
                            Text("Ввести вручную").tag(false)
                        }
                        .pickerStyle(.segmented)
                        .colorScheme(.dark) // Темный стиль переключателя
                        .padding(.vertical, 5)
                        
                        // --- БЛОК РАСЧЕТА ИЛИ ВВОДА ---
                        if isAutoCalculate {
                            // КАЛЬКУЛЯТОР
                            VStack(spacing: 12) {
                                HStack {
                                    Text("Срок кредита:")
                                        .foregroundColor(.gray)
                                    Spacer()
                                    // Показываем сколько месяцев выбрано
                                    Text("\(Int(selectedMonths)) мес.")
                                        .font(.cygreBlack(18))
                                        .foregroundColor(.cardYellow)
                                }
                                
                                // Ползунок (Слайдер) от 1 до 60 месяцев
                                Slider(value: $selectedMonths, in: 1...60, step: 1)
                                    .accentColor(.cardYellow)
                                
                                Divider().background(Color.gray)
                                
                                // Результат расчета
                                HStack {
                                    Text("Платеж в месяц:")
                                        .foregroundColor(.gray)
                                    Spacer()
                                    Text(formatCurrency(calculatedMonthlyPayment))
                                        .font(.cygreBlack(24))
                                        .foregroundColor(.white)
                                }
                            }
                            .padding()
                            .background(Color.white.opacity(0.05))
                            .cornerRadius(20)
                            
                        } else {
                            // РУЧНОЙ ВВОД
                            CustomInput(placeholder: "Ежемесячный платеж (₽)", text: $manualMonthlyPayment)
                                .keyboardType(.decimalPad)
                        }
                        
                        // 5. ОПИСАНИЕ (ЗАМЕТКИ)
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
                        
                        // 6. УВЕДОМЛЕНИЯ
                        Toggle(isOn: $isNotifyOn) {
                            Text("Напоминать о платеже")
                                .foregroundColor(.white)
                                .font(.cygreRegular(16))
                        }
                        .tint(.cardYellow)
                        .padding(.vertical, 5)
                        
                        // Пустое место снизу, чтобы кнопка не перекрывала контент
                        Spacer(minLength: 80)
                    }
                    .padding(.horizontal, 20)
                }
            }
            
            // --- КНОПКА СОХРАНИТЬ (ВНИЗУ) ---
            VStack {
                Spacer()
                Button(action: {
                    // Вызываем менеджер для сохранения
                    manager.addPayment(
                        context: viewContext,
                        title: name,
                        totalAmount: amount,
                        monthlyPayment: finalMonthlyPaymentString, // Передаем или расчет, или ввод
                        notes: description,
                        date: startDate, // <-- Передаем выбранную дату!
                        isRecurring: true, // По умолчанию считаем, что кредит регулярный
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
                .disabled(name.isEmpty || amount.isEmpty) // Блокируем, если пусто
                .opacity(name.isEmpty || amount.isEmpty ? 0.5 : 1) // Делаем бледной
                .padding(.horizontal, 20)
                .padding(.bottom, 10)
            }
        }
    }
    
    // Форматирование для красивого отображения (12 500 ₽)
    func formatCurrency(_ value: Double) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.maximumFractionDigits = 0
        formatter.groupingSeparator = " "
        return (formatter.string(from: NSNumber(value: value)) ?? "0") + " ₽"
    }
}

// --- КОМПОНЕНТ ПОЛЯ ВВОДА ---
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
            .colorScheme(.light) // Чтобы клавиатура и плейсхолдер были светлыми
    }
}
