//
//  Dashboard.swift
//  CreditTrackerApp
//
//  Created by Stepan Tretyakov on 23.01.2026.
//

import Foundation
import SwiftUI

struct DashboardView: View {
    // Временные данные для верстки (потом заменим на Core Data)
    // Массив кортежей: (Название, Сумма, Платеж, Дата, Цвет)
    let dummyCredits = [
        ("Долг по кредитке", 32500.0, 1200.0, "21.12", Color.cardPink),
        ("Кредит на айфон", 60000.0, 3200.0, "13.12", Color.cardGreen),
        ("Долг по ипотеке", 1232500.0, 21200.0, "12.12", Color.cardPink)
    ]
    
    var body: some View {
        NavigationView { // Для навигации
            ZStack {
                // Темный фон на весь экран
                Color.appBackground.ignoresSafeArea()
                
                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 24) {
                        
                        // --- ХЕДЕР (Сумма долга) ---
                        HStack {
                            VStack(alignment: .leading, spacing: 8) {
                                Text("723 434 ₽") // Общая сумма
                                    .font(.system(size: 34, weight: .bold))
                                    .foregroundColor(.textPrimary)
                                
                                Text("Сумма долга")
                                    .font(.system(size: 16, weight: .medium))
                                    .foregroundColor(.gray)
                            }
                            Spacer()
                            
                            // Кнопка добавления (+)
                            NavigationLink(destination: AddCreditView()) {
                                Image(systemName: "plus")
                                    .font(.system(size: 20, weight: .bold))
                                    .foregroundColor(.black)
                                    .frame(width: 44, height: 44)
                                    .background(Color.cardYellow) // Желтый круг
                                    .clipShape(Circle())
                            }
                        }
                        .padding(.top, 10)
                        
                        // Разделитель или надпись
                        HStack {
                            Text("Долги")
                                .font(.system(size: 20, weight: .bold))
                                .foregroundColor(.white)
                            Spacer()
                            Text("ежемесячно")
                                .font(.system(size: 14))
                                .foregroundColor(.gray)
                        }
                        .padding(.top, 10)
                        
                        // --- СПИСОК КАРТОЧЕК ---
                        ForEach(0..<dummyCredits.count, id: \.self) { index in
                            let item = dummyCredits[index]
                            
                            CreditCardView(
                                title: item.0,
                                amount: item.1,
                                monthlyPayment: item.2,
                                date: item.3,
                                themeColor: item.4
                            )
                        }
                        
                        // Отступ снизу, чтобы контент не прилипал
                        Spacer(minLength: 50)
                    }
                    .padding(.horizontal, 20)
                }
            }
            .navigationBarHidden(true) // Скрываем стандартный навбар, у нас свой
        }
    }
}

#Preview {
    DashboardView()
}
