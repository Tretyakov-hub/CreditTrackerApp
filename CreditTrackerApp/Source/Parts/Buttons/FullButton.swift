//
//  FullButton.swift
//  CreditTrackerApp
//
//  Created by Stepan Tretyakov on 22.01.2026.
//

import SwiftUI

struct FullButton: View{
    var body: some View {
        Button {
            //
        } label: {
            Text("Оплатить")
                .cyrge(.light, 12)
                .foregroundColor(.appBlack)
                .padding(.top, 12)
                .padding(.bottom, 16)
                .frame(maxWidth: .infinity)
                .background(.appBlack)
                .clipShape(.capsule)
        }
    }
}
