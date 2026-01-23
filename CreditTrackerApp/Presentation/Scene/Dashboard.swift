//
//  Dashboard.swift
//  CreditTrackerApp
//
//  Created by Stepan Tretyakov on 23.01.2026.
//

import SwiftUI

struct DashboardView: View {
    // Временные данные для проверки верстки
    let demoData = [
        ("Долг по кредитке", 32500.0, 1200.0, "21.12", Color.cardPink),
        ("Кредит на айфон", 60000.0, 3200.0, "13.12", Color.cardGreen),
        ("Ипотека", 1232500.0, 21200.0, "12.12", Color.cardPink)
    ]
    
    var body: some View {
        NavigationView {
            ZStack {
                // Темный фон
                Color.appBackground.ignoresSafeArea()
                
                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 24) {
                        
                        // --- ХЕДЕР (Сумма и кнопка +) ---
                        HStack(alignment: .top) {
                            VStack(alignment: .leading, spacing: 4) {
                                Text("723 434 ₽")
                                    .font(.cygreBlack(34)) // Твой жирный шрифт
                                    .foregroundColor(.textPrimary)
                                
                                Text("Сумма долга")
                                    .font(.cygreRegular(16))
                                    .foregroundColor(.gray)
                            }
                            
                            Spacer()
                            
                            // Желтая кнопка "+" (переход на добавление)
                            NavigationLink(destination: AddCreditView()) {
                                Image(systemName: "plus")
                                    .font(.system(size: 20, weight: .bold))
                                    .foregroundColor(.black)
                                    .frame(width: 44, height: 44)
                                    .background(Color.cardYellow)
                                    .clipShape(Circle())
                            }
                        }
                        .padding(.top, 10)
                        
                        // --- ЗАГОЛОВОК СПИСКА ---
                        HStack {
                            Text("Долги")
                                .font(.cygreBlack(20))
                                .foregroundColor(.white)
                            Spacer()
                            Text("ежемесячно")
                                .font(.cygreRegular(14))
                                .foregroundColor(.gray)
                        }
                        
                        // --- СПИСОК КАРТОЧЕК ---
                        ForEach(0..<demoData.count, id: \.self) { index in
                            let item = demoData[index]
                            
                            CreditCardView(
                                title: item.0,
                                amount: item.1,
                                monthlyPayment: item.2,
                                date: item.3,
                                themeColor: item.4
                            )
                        }
                        
                        Spacer(minLength: 50)
                    }
                    .padding(.horizontal, 20)
                }
            }
            .navigationBarHidden(true)
        }
    }
}

#Preview {
    DashboardView()
}
