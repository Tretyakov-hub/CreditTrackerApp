//
//  HistoryView.swift
//  CreditTrackerApp
//
//  Created by Stepan Tretyakov on 23.01.2026.
//

import Foundation
import SwiftUI

struct HistoryView: View {
    
    let historyItems = [
        ("Кредит на айфон", "13.12.2025", "-3 200 ₽"),
        ("Ипотека", "12.12.2025", "-21 200 ₽"),
        ("Долг по кредитке", "21.11.2025", "-1 200 ₽"),
        ("Кредит на айфон", "13.11.2025", "-3 200 ₽")
    ]
    
    var body: some View {
        NavigationView {
            ZStack {
                Color.appBackground.ignoresSafeArea()
                
                VStack(alignment: .leading) {
                    Text("История платежей")
                        .font(.system(size: 34, weight: .bold))
                        .foregroundColor(.white)
                        .padding(.top, 20)
                        .padding(.horizontal, 20)
                    
                    ScrollView {
                        VStack(spacing: 16) {
                            ForEach(0..<historyItems.count, id: \.self) { index in
                                let item = historyItems[index]
                                
                                // Плашка платежа
                                HStack {
                                    VStack(alignment: .leading, spacing: 4) {
                                        Text(item.0)
                                            .font(.system(size: 16, weight: .medium))
                                            .foregroundColor(.white)
                                        Text(item.1)
                                            .font(.system(size: 14))
                                            .foregroundColor(.gray)
                                    }
                                    
                                    Spacer()
                                    
                                    Text(item.2)
                                        .font(.system(size: 18, weight: .bold))
                                        .foregroundColor(.white)
                                }
                                .padding()
                                .background(Color.white.opacity(0.1)) // Полупрозрачная плашка
                                .cornerRadius(16)
                            }
                        }
                        .padding(20)
                    }
                }
            }
            .navigationBarHidden(true)
        }
    }
}

#Preview {
    HistoryView()
}
