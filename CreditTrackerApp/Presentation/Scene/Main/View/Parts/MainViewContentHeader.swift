//
//  MainViewContentHeader.swift
//  CreditTrackerApp
//
//  Created by Stepan Tretyakov on 22.01.2026.
//

import SwiftUI

// это заголовок для основного содержимого в представлении MainView. Он включает в себя горизонтальный стек, который содержит текст и кнопку.
struct MainViewContentHeader: View {
    var body: some View {
        VStack{
            HStack{
                Text("Долги")
                    .cyrge(.black, 16)
                    .foregroundStyle(.appYell)
                Spacer()
                HStack(spacing: 16){
                    Button {
                        //
                    } label: {
                        Text("ежемесячно")
                            .cyrge(.black, 12)
                            .foregroundStyle(.white)
                    }
                    
                    Button {
                        //
                    } label: {
                        Text("разово")
                            .cyrge(.light, 12)
                            .foregroundStyle(.white)
                    }
                }
            }
            HStack(spacing: 4){
                Text("P 25,500 /")
                    .cyrge(.black,14)
                Text("каждый месяц")
                    .cyrge(.regular, 14)
            }
            .foregroundStyle(.white)
        }
    }
}
