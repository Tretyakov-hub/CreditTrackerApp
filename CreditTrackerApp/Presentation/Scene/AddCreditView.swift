//
//  AddCreditView.swift
//  CreditTrackerApp
//
//  Created by Stepan Tretyakov on 23.01.2026.
//

import SwiftUI

struct AddCreditView: View {
    @Environment(\.dismiss) var dismiss // Чтобы закрывать экран
    
    // Поля ввода
    @State private var name: String = ""
    @State private var amount: String = ""
    @State private var monthlyPayment: String = ""
    @State private var description: String = ""
    @State private var isNotifyOn: Bool = true
    @State private var paymentType = 0 // 0 - Ежемесячно, 1 - Разово
    
    var body: some View {
        ZStack {
            Color.appBackground.ignoresSafeArea()
            
            VStack(spacing: 24) {
                // Заголовок экрана
                Text("Добавить платеж")
                    .font(.cygreBlack(20))
                    .foregroundColor(.white)
                    .padding(.top, 20)
                
                // Переключатель (Segmented Control)
                Picker("", selection: $paymentType) {
                    Text("Каждый месяц").tag(0)
                    Text("Разово").tag(1)
                }
                .pickerStyle(.segmented)
                .colorScheme(.dark) // Темный стиль переключателя
                .padding(.horizontal, 20)
                
                // --- БЛОК ПОЛЕЙ ВВОДА ---
                VStack(spacing: 16) {
                    
                    // Поле названия
                    CustomInput(placeholder: "Название платежа", text: $name)
                    
                    // Два поля в ряд (Сумма и Платеж)
                    HStack(spacing: 12) {
                        CustomInput(placeholder: "Общая сумма", text: $amount)
                            .keyboardType(.decimalPad)
                        
                        CustomInput(placeholder: "Ежемес. платеж", text: $monthlyPayment)
                            .keyboardType(.decimalPad)
                    }
                    
                    // Поле описания (TextEditor)
                    ZStack(alignment: .topLeading) {
                        if description.isEmpty {
                            Text("Описание")
                                .font(.cygreRegular(16))
                                .foregroundColor(.gray)
                                .padding(.horizontal, 20)
                                .padding(.vertical, 16)
                        }
                        TextEditor(text: $description)
                            .scrollContentBackground(.hidden) // Убираем стандартный фон
                            .background(Color.white)
                            .cornerRadius(28)
                            .foregroundColor(.black)
                            .font(.cygreRegular(16))
                            .frame(height: 120)
                    }
                    
                    // Тоггл уведомлений
                    HStack {
                        Text("Уведомления о платеже")
                            .font(.cygreRegular(14))
                            .foregroundColor(.gray)
                        Spacer()
                        Toggle("", isOn: $isNotifyOn)
                            .labelsHidden()
                            .tint(Color.cardYellow)
                    }
                }
                .padding(.horizontal, 20)
                
                Spacer()
                
                // --- ЖЕЛТАЯ КНОПКА ---
                Button(action: {
                    dismiss() // Пока просто закрывает экран
                }) {
                    Text("Добавить")
                        .font(.cygreBlack(16))
                        .foregroundColor(.black)
                        .frame(maxWidth: .infinity)
                        .frame(height: 56)
                        .background(Color.cardYellow)
                        .cornerRadius(28)
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 10)
            }
        }
        .navigationBarHidden(true) // Скрываем стандартную кнопку "Назад"
    }
}

// Вспомогательный компонент для красивого поля ввода
struct CustomInput: View {
    let placeholder: String
    @Binding var text: String
    
    var body: some View {
        TextField(placeholder, text: $text)
            .font(.cygreRegular(16))
            .padding(.horizontal, 20)
            .frame(height: 56)
            .background(Color.white)
            .cornerRadius(28)
            .foregroundColor(.black)
            .colorScheme(.light) // Чтобы курсор и плейсхолдер были темными
    }
}

#Preview {
    AddCreditView()
}
