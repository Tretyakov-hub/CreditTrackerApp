//
//  CreditCardView.swift
//  CreditTrackerApp
//
//  Created by Stepan Tretyakov on 23.01.2026.
//

import Foundation

import SwiftUI

struct CreditCardView: View {
    let title: String
    let amount: Double
    let monthlyPayment: Double
    let date: String
    let themeColor: Color
    
    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            // Заголовок 
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 4) {
                    Text(title)
                        .font(.system(size: 22, weight: .black))
                        .foregroundColor(.black)
                    
                    Text("\(Int(amount)) ₽ / Остаток")
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(.black.opacity(0.6))
                }
                Spacer()
                
            }
            
            // Текст-заглушка
            Text("Автоматический расчет графика и напоминаний для клиента.")
                .font(.system(size: 13, weight: .regular))
                .foregroundColor(.black.opacity(0.7))
                .lineLimit(2)
            
            
            Rectangle()
                .frame(height: 1)
                .foregroundColor(.black.opacity(0.1))
                .padding(.vertical, 4)
            
            // Сумма в месяц и дата
            HStack {
                VStack(alignment: .leading) {
                    Text(String(format: "%.0f ₽ / Месяц", monthlyPayment))
                        .font(.system(size: 18, weight: .heavy))
                        .foregroundColor(.black)
                }
                
                Spacer()
                
                // Бейдж с датой
                Text("оплачен \(date)")
                    .font(.system(size: 12, weight: .bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 6)
                    .background(Color.white.opacity(0.6))
                    .cornerRadius(8)
                    .foregroundColor(.black)
            }
            
            // Кнопка "Подробнее"
            Button(action: {
                
            }) {
                Text("Подробнее")
                    .font(.system(size: 15, weight: .medium))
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
        .background(themeColor)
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
