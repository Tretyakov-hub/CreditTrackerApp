//
//  AddCreditView.swift
//  CreditTrackerApp
//
//  Created by Stepan Tretyakov on 23.01.2026.
//

import Foundation
import SwiftUI

struct AddCreditView: View {
    // Чтобы закрывать экран после сохранения
    @Environment(\.dismiss) var dismiss
    
    // Состояния полей
    @State private var paymentType = 0 // 0 - Каждый месяц, 1 - Разово
    @State private var name: String = ""
    @State private var amount: String = ""
    @State private var monthlyPayment: String = ""
    @State private var description: String = ""
    @State private var isNotifyOn: Bool = true
    
    var body: some View {
        ZStack {
            // Темный фон
            Color.appBackground.ignoresSafeArea()
            
            VStack(spacing: 24) {
                // Заголовок
                Text("Добавить платеж")
                    .font(.system(size: 20, weight: .bold))
                    .foregroundColor(.white)
                    .padding(.top, 20)
                
                // Переключатель (Segmented Control)
                Picker("Тип", selection: $paymentType) {
                    Text("Каждый месяц").tag(0)
                    Text("Разово").tag(1)
                }
                .pickerStyle(.segmented)
                .colorScheme(.dark) // Чтобы выглядело красиво на темном
                .padding(.horizontal)
                
                // Поля ввода
                VStack(spacing: 16) {
                    // Текстовое поле для Имени
                    CustomTextField(placeholder: "Название платежа", text: $name)
                    
                    // Два поля в ряд (Сумма и Платеж)
                    HStack(spacing: 12) {
                        CustomTextField(placeholder: "Общая сумма", text: $amount)
                            .keyboardType(.decimalPad)
                        
                        CustomTextField(placeholder: "Ежемес. платеж", text: $monthlyPayment)
                            .keyboardType(.decimalPad)
                    }
                    
                    // Большое поле описания
                    ZStack(alignment: .topLeading) {
                        if description.isEmpty {
                            Text("Описание")
                                .foregroundColor(.gray)
                                .padding(.horizontal, 20)
                                .padding(.vertical, 16)
                        }
                        TextEditor(text: $description)
                            .scrollContentBackground(.hidden)
                            .background(Color.white)
                            .cornerRadius(24)
                            .foregroundColor(.black)
                            .frame(height: 120)
                    }
                    
                    // Тоггл уведомлений
                    HStack {
                        Text("Уведомления о платеже")
                            .foregroundColor(.gray)
                            .font(.system(size: 14))
                        Spacer()
                        Toggle("", isOn: $isNotifyOn)
                            .labelsHidden()
                            .tint(Color.cardYellow)
                    }
                }
                .padding(.horizontal)
                
                Spacer()
                
                // Желтая кнопка "Добавить"
                Button(action: {
                    // Пока просто закрываем, логику добавим позже
                    dismiss()
                }) {
                    Text("Добавить")
                        .font(.system(size: 16, weight: .bold))
                        .foregroundColor(.black)
                        .frame(maxWidth: .infinity)
                        .frame(height: 56)
                        .background(Color.cardYellow)
                        .cornerRadius(28)
                }
                .padding(.horizontal)
                .padding(.bottom, 20)
            }
        }
    }
}

// Вспомогательный компонент для красивых белых полей (как на макете)
struct CustomTextField: View {
    var placeholder: String
    @Binding var text: String
    
    var body: some View {
        TextField(placeholder, text: $text)
            .padding(.horizontal, 20)
            .frame(height: 56)
            .background(Color.white)
            .cornerRadius(28)
            .foregroundColor(.black)
            .colorScheme(.light) // Чтобы плейсхолдер был серым
    }
}

#Preview {
    AddCreditView()
}
