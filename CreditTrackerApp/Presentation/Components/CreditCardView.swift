//
//  CreditCardView.swift
//  CreditTrackerApp
//
//  Created by Stepan Tretyakov on 23.01.2026.
//

import SwiftUI

struct CreditCardView: View {
    let title: String
    let amount: Double
    let monthlyPayment: Double
    let date: String
    let themeColor: Color
    
    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            // Верхняя часть
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 4) {
                    Text(title)
                        .font(.cygreBlack(22)) // <-- Используем Cygre Black
                        .foregroundColor(.black)
                    
                    Text("\(Int(amount)) ₽ / Остаток")
                        .font(.cygreRegular(14)) // <-- Используем Cygre Regular
                        .foregroundColor(.black.opacity(0.6))
                }
                Spacer()
            }
            
            // Описание
            Text("Автоматический расчет графика и напоминаний для клиента.")
                .font(.cygreLight(13))
                .foregroundColor(.black.opacity(0.7))
                .lineLimit(2)
            
            // Разделитель
            Rectangle()
                .frame(height: 1)
                .foregroundColor(.black.opacity(0.1))
                .padding(.vertical, 4)
            
            // Нижняя часть
            HStack {
                VStack(alignment: .leading) {
                    Text(String(format: "%.0f ₽ / Месяц", monthlyPayment))
                        .font(.cygreBlack(18))
                        .foregroundColor(.black)
                }
                
                Spacer()
                
                // Бейдж с датой
                Text("оплачен \(date)")
                    .font(.cygreRegular(12)) 
                    .padding(.horizontal, 10)
                    .padding(.vertical, 6)
                    //.background(Color.white.opacity(0.6))
                    .background(Color.appYell.opacity(0.8))
                    .cornerRadius(8)
                    .foregroundColor(.black)
            }
            
            // Кнопка "Подробнее"
            Button(action: { }) {
                Text("Подробнее")
                    
                    .font(.cygreRegular(15))
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 12)
                    .overlay(
                        RoundedRectangle(cornerRadius: 14)
                            .stroke(Color.black.opacity(0.1), lineWidth: 1)
                    )
                    
                    .foregroundColor(.black)
                    
            }
        }
        .padding(24)
        .background(themeColor) // <-- Используем новые точные цвета
        .cornerRadius(32)
        
    }
}

#Preview {
    ZStack {
        Color.appBackground.ignoresSafeArea()
        VStack {
            CreditCardView(
                title: "Кредит на айфон",
                amount: 60000,
                monthlyPayment: 3200,
                date: "13.12",
                themeColor: .cardGreen
            )
            CreditCardView(
                title: "Долг по ипотеке",
                amount: 3500000,
                monthlyPayment: 21200,
                date: "21.12",
                themeColor: .cardPink
            )
        }
        .padding()
    }
}
