//
//  ContentView.swift
//  CreditTrackerApp
//
//  Created by Stepan Tretyakov on 17.01.2026.
//

import SwiftUI
struct ContentView: View {
    var body: some View {
        ZStack(alignment: .top){
           HeaderView()
            .zIndex(1)
            ScrollView {
                VStack(alignment: .leading){
                    MainViewContentHeader()
                }
                .padding(.top, 130)
            }
          
        }
        .padding(.horizontal, 20)
        .background(.appBlack)
    }
}
