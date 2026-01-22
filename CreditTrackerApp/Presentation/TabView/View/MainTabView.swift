//
//  MainTabView.swift
//  CreditTrackerApp
//
//  Created by Stepan Tretyakov on 18.01.2026.
//

import Foundation
import SwiftUI

struct MainTabView: View {
    init() {
        UITabBar.appearance().isHidden = true
    }
    var body: some View {
        ZStack(alignment: .bottom){
            TabView {
                ContentView()
            }
            HStack{
                
            }
        }
    }
}

#Preview {
    MainTabView()
}
