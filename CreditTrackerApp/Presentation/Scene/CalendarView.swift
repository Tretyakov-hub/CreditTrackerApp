//
//  CalendarView.swift
//  CreditTrackerApp
//
//  Created by Stepan Tretyakov on 24.01.2026.
//

import Foundation
import SwiftUI

struct CalendarView: View {
    @State private var selectedDate = Date()
    
    var body: some View {
        NavigationView {
            ZStack {
                Color.appBackground.ignoresSafeArea()
                
                VStack(spacing: 20) {
                    Text("Календарь выплат")
                        .font(.cygreBlack(24))
                        .foregroundColor(.white)
                        .padding(.top, 20)
                    
                    // Стандартный календарь iOS
                    DatePicker(
                        "Выбор даты",
                        selection: $selectedDate,
                        displayedComponents: [.date]
                    )
                    .datePickerStyle(.graphical) // Стиль календарика
                    .colorScheme(.dark) // Темная тема
                    .accentColor(Color.cardYellow)
                    .padding()
                    .background(Color.white.opacity(0.05))
                    .cornerRadius(20)
                    .padding(.horizontal, 20)
                    
                    // Блок подсказки
                    VStack(alignment: .leading, spacing: 10) {
                        Text("В этот день:")
                            .font(.headline)
                            .foregroundColor(.gray)
                        
                        // Здесь в будущем можно фильтровать платежи по дате
                        HStack {
                            Image(systemName: "checkmark.circle")
                                .foregroundColor(.cardGreen)
                            Text("Платежей не найдено")
                                .foregroundColor(.white)
                        }
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(20)
                    
                    Spacer()
                }
            }
            .navigationBarHidden(true)
        }
    }
}
