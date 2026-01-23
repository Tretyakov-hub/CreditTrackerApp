//
//  AddCreditView.swift
//  CreditTrackerApp
//
//  Created by Stepan Tretyakov on 23.01.2026.
//

import SwiftUI

struct AddCreditView: View {
    @Environment(\.dismiss) var dismiss
    // Доступ к базе данных
    @Environment(\.managedObjectContext) private var viewContext
    
    // Менеджер логики
    @StateObject private var manager = CreditManager()
    
    // Состояния полей
    @State private var name: String = ""
    @State private var amount: String = ""
    @State private var monthlyPayment: String = ""
    @State private var description: String = ""
    @State private var isNotifyOn: Bool = true
    @State private var paymentType = 0
    
    var body: some View {
        ZStack {
            Color.appBackground.ignoresSafeArea()
            
            VStack(spacing: 24) {
                Text("Добавить платеж")
                    .font(.cygreBlack(20))
                    .foregroundColor(.white)
                    .padding(.top, 20)
                
                Picker("", selection: $paymentType) {
                    Text("Каждый месяц").tag(0)
                    Text("Разово").tag(1)
                }
                .pickerStyle(.segmented)
                .colorScheme(.dark)
                .padding(.horizontal, 20)
                
                VStack(spacing: 16) {
                    CustomInput(placeholder: "Название платежа", text: $name)
                    
                    HStack(spacing: 12) {
                        CustomInput(placeholder: "Общая сумма", text: $amount)
                            .keyboardType(.decimalPad)
                        
                        CustomInput(placeholder: "Ежемес. платеж", text: $monthlyPayment)
                            .keyboardType(.decimalPad)
                    }
                    
                    ZStack(alignment: .topLeading) {
                        if description.isEmpty {
                            Text("Описание")
                                .font(.cygreRegular(16))
                                .foregroundColor(.gray)
                                .padding(.horizontal, 20)
                                .padding(.vertical, 16)
                        }
                        TextEditor(text: $description)
                            .scrollContentBackground(.hidden)
                            .background(Color.white)
                            .cornerRadius(28)
                            .foregroundColor(.black)
                            .font(.cygreRegular(16))
                            .frame(height: 120)
                    }
                    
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
                
                // КНОПКА ДОБАВИТЬ
                Button(action: {
                    // Лог для проверки
                    print("📢 ОТПРАВЛЯЮ: Имя='\(name)', Сумма='\(amount)'")
                    
                    manager.addPayment(
                        context: viewContext,
                        title: name,
                        totalAmount: amount,
                        monthlyPayment: monthlyPayment,
                        notes: description,
                        isRecurring: paymentType == 0,
                        isNotify: isNotifyOn
                    )
                    dismiss()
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
        .navigationBarHidden(true)
    }
}

// --- ВАЖНОЕ ИСПРАВЛЕНИЕ НИЖЕ ---
struct CustomInput: View {
    let placeholder: String
    
    // ЗДЕСЬ ОБЯЗАТЕЛЬНО ДОЛЖНО БЫТЬ @Binding, А НЕ @State!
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
