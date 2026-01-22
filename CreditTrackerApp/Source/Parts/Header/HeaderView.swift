//
//  MainHeaderView.swift
//  CreditTrackerApp
//
//  Created by Stepan Tretyakov on 22.01.2026.
//

import SwiftUI
//  MARK: - HeaderView
// общая структура для заголовка
struct HeaderView: View {
    var body: some View{
        VStack(alignment: .leading, spacing: -7){
            HStack{
                Text("723 435 P")
                    .cyrge(.black, 27)
                    .foregroundStyle(.white)
                    .offset(y: -2)
                Spacer()
                Button {
                    //
                } label: {
                    ZStack {
                        Circle()
                            .fill(.appYell)
                            .frame(width: 25)
                        Image(systemName: "plus")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 11)
                            .foregroundStyle(.appBlack)
                    }
                }
                
            }
            VStack(alignment: .leading, spacing: -7){
                Text("Сумма долга")
                    .cyrge(.black,32)
                Text("15 декабря")
                    .cyrge(.light, 16)
            }
            .foregroundStyle(.appYell)
        }
        .padding(.bottom, 20)
        .background(.appBlack)
    }
}
