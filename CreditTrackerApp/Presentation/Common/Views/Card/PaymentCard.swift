//
//  PaymentCard.swift
//  CreditTrackerApp
//
//  Created by Stepan Tretyakov on 22.01.2026.
//

import Foundation
import SwiftUI

struct PaymentCard: View{
    var body: some View{
        VStack(alignment: .leading, spacing: 12){
            VStack(alignment: .leading, spacing: 5){
                VStack(alignment: .leading, spacing: 10){
                    VStack(alignment: .leading, spacing: 0){
                        Text("Долг по кредитке")
                            .cyrge(.black, 24)
                        HStack(spacing: 5){
                            Text("P 32 500")
                                .cyrge(.black, 12)
                            Text("/ Остаток")
                                .cyrge(.regular, 12)
                        }
                    }
                    Text("This course will be your personal guide to be an UI")
                        .cyrge(.regular, 14)
                }
                HStack{
                    HStack(spacing: 5){
                        Text("P 1200")
                            .cyrge(.black, 18)
                        Text("/ Месяц")
                            .cyrge(.regular, 18)
                        
                    }
                    Spacer()
                    HStack(spacing: 5){
                        Text("оплатить до")
                            .cyrge(.light, 12)
                        Text("21.12")
                            .cyrge(.black, 12)
                    }
                    .padding(.horizontal, 11)
                    .padding(.bottom, 4)
                    .background(.appBlack)
                    .foregroundStyle(.white)
                    .clipShape(Capsule())
                }
            }
            HStack(){
                FullButton()
                SolidButton()
            }
        }
        .padding(.horizontal, 12)
        .padding(.top, 10)
        .padding(.bottom, 20)
        .background(.appRed)
        .clipShape(RoundedRectangle(cornerRadius: 25))
    }
}
