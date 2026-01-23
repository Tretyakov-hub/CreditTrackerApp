//
//  MainTabView.swift
//  CreditTrackerApp
//
//  Created by Stepan Tretyakov on 18.01.2026.
//

import Foundation
import SwiftUI

struct MainTabView: View {
    @State var selectionPage: TabPage = .main
    init() {
        UITabBar.appearance().isHidden = true
    }
    var body: some View {
        ZStack(alignment: .bottom){
            TabView(selection: $selectionPage) {
                ContentView()
                    .tag(TabPage.main)
                Text("second page")
                    .tag(TabPage.paymentList)
            }
            HStack(spacing: 62){
                TabItem(image: "house", text: "главная", pageType: .main, selected: $selectionPage)
                TabItem(image: "list.bullet.rectangle.portrait", text: "платежи", pageType: .paymentList, selected: $selectionPage)
            }
            .frame(maxWidth: .infinity)
            .padding(.top, 20)
            .padding(.bottom, 1)
            
        }
    }
}

#Preview {
    MainTabView()
}

struct TabItem: View {
    var image: String
    var text: String
    var pageType: TabPage
    @Binding var selected: TabPage
    var body: some View {
        Button {
            selected = pageType
        } label: {
            VStack {
                Image(systemName: image)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 16, height: 16)
                Text(text)
                    .cyrge(.light, 10)
            }
            .foregroundStyle(pageType == selected ? .appBlack : .appYell)
            .padding(.vertical, 6)
            .padding(.horizontal, 17)
            .background(pageType == selected ? .appYell : .clear)
            .clipShape(RoundedRectangle(cornerRadius: 35))
        }
    }
}
