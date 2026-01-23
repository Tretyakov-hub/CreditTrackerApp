//
//  Color+Ext.swift
//  CreditTrackerApp
//
//  Created by Stepan Tretyakov on 23.01.2026.
//

import Foundation
import SwiftUI

extension Color {
    // Темный фон 
    static let appBackground = Color(red: 0.11, green: 0.11, blue: 0.12)
    
    // Цвета карточек
    static let cardPink = Color(red: 1.0, green: 0.65, blue: 0.65)
    static let cardGreen = Color(red: 0.85, green: 0.93, blue: 0.85)
    static let cardYellow = Color(red: 1.0, green: 0.96, blue: 0.76)
    
    // Текст
    static let textPrimary = Color.white
    static let textSecondary = Color.gray
    static let textBlack = Color.black // Для текста на светлых карточках
}
