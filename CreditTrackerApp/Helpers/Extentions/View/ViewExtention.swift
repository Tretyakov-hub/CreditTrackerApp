//
//  ViewExtention.swift
//  CreditTrackerApp
//
//  Created by Stepan Tretyakov on 22.01.2026.
//

import Foundation
import SwiftUI

// расширениие для View для применения шрифта Cygre
extension View {
    func cyrge(_ font: Cygre = .regular, _ size: CGFloat) -> some View {
        self
            .font(.custom(font.rawValue, size: size))
    }
}
