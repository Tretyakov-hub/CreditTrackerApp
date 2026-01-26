//
//  Font+Ext.swift
//  CreditTrackerApp
//
//  Created by Stepan Tretyakov on 23.01.2026.
//

import Foundation
import SwiftUI

extension Font {
    // Хелперы для шрифта Cygre
    
    /// Жирный заголовок (для сумм и названий)
    static func cygreBlack(_ size: CGFloat) -> Font {
        return Font.custom("cygre-black", size: size)
    }
    
    /// Основной текст
    static func cygreRegular(_ size: CGFloat) -> Font {
        return Font.custom("cygre-regular", size: size)
    }
    
    /// Тонкий текст (для описаний)
    static func cygreLight(_ size: CGFloat) -> Font {
        return Font.custom("Cygre-Light", size: size)
    }
}
