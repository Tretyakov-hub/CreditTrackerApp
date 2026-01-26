//
//  Color+Ext.swift
//  CreditTrackerApp
//
//  Created by Stepan Tretyakov on 23.01.2026.
//
import SwiftUI

extension Color {
    // Основной темный фон (#1C1C1E)
    static let appBackground = Color(red: 28/255, green: 28/255, blue: 30/255)
    
    // --- ПАЛИТРА КАРТОЧЕК ---
    
    // Твой цвет (КРАСНЫЙ / ПРОСРОЧКА)
    static let cardPink = Color(red: 255/255, green: 128/255, blue: 128/255)
    
    // Зеленый (ОК / ОПЛАЧЕНО)
    static let cardGreen = Color(red: 215/255, green: 245/255, blue: 225/255)
    
    // Желтый (АКЦЕНТ / КНОПКИ)
    static let cardYellow = Color(red: 255/255, green: 248/255, blue: 205/255)
    
    // Текст
    static let textPrimary = Color.white
    static let textBlack = Color.black.opacity(0.9)
}
