//
//  SolidButton.swift
//  CreditTrackerApp
//
//  Created by Stepan Tretyakov on 22.01.2026.
//

import SwiftUI

struct SolidButton: View{
    var body: some View {
        Button {
            //
        } label: {
            Text("Подробнее")
                .cyrge(.light, 12)
                .padding(.top, 12)
                .padding(.bottom, 16)
                .frame(maxWidth: .infinity)
                .foregroundStyle(.appBlack)
                
        }
    }
}
