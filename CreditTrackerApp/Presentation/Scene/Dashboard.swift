//
//  Dashboard.swift
//  CreditTrackerApp
//
//  Created by Stepan Tretyakov on 23.01.2026.
//
import SwiftUI
internal import CoreData

struct DashboardView: View {
    @Environment(\.managedObjectContext) private var viewContext
    
    // Переменная, которая управляет открытием окна "Добавить"
    @State private var showAddSheet = false
    
    @FetchRequest(
        sortDescriptors: [NSSortDescriptor(keyPath: \CreditEntity.date, ascending: false)],
        animation: .default)
    private var credits: FetchedResults<CreditEntity>
    
    private var totalDebt: Double {
        credits.reduce(0) { $0 + $1.totalAmount }
    }
    
    var body: some View {
        NavigationView {
            ZStack {
                Color.appBackground.ignoresSafeArea()
                
                List {
                    // ХЕДЕР
                    Section {
                        VStack(alignment: .leading, spacing: 24) {
                            HStack(alignment: .top) {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(formatCurrency(totalDebt))
                                        .font(.cygreBlack(34))
                                        .foregroundColor(.textPrimary)
                                    Text("Сумма долга")
                                        .font(.cygreRegular(16))
                                        .foregroundColor(.gray)
                                }
                                Spacer()
                                
                                // --- ИСПРАВЛЕННАЯ КНОПКА ПЛЮС ---
                                Button(action: {
                                    showAddSheet = true // 1. Открываем окно
                                }) {
                                    Image(systemName: "plus")
                                        .font(.system(size: 20, weight: .bold))
                                        .foregroundColor(.black)
                                        .frame(width: 44, height: 44)
                                        .background(Color.cardYellow)
                                        .clipShape(Circle())
                                }
                                .buttonStyle(PlainButtonStyle())
                                // 2. Привязываем модальное окно (Sheet)
                                .sheet(isPresented: $showAddSheet) {
                                    AddCreditView()
                                }
                            }
                            
                            HStack {
                                Text("Долги")
                                    .font(.cygreBlack(20))
                                    .foregroundColor(.white)
                                Spacer()
                                Text("свайп для удаления")
                                    .font(.cygreRegular(12))
                                    .foregroundColor(.gray.opacity(0.5))
                            }
                        }
                        .padding(.top, 10)
                        .padding(.bottom, 10)
                    }
                    .listRowBackground(Color.clear)
                    .listRowSeparator(.hidden)
                    .listRowInsets(EdgeInsets(top: 0, leading: 20, bottom: 0, trailing: 20))
                    
                    // СПИСОК
                    if credits.isEmpty {
                        Section {
                            VStack(spacing: 12) {
                                Image(systemName: "tray")
                                    .font(.system(size: 40))
                                    .foregroundColor(.gray)
                                Text("Список пуст")
                                    .font(.cygreRegular(16))
                                    .foregroundColor(.gray)
                            }
                            .frame(maxWidth: .infinity, alignment: .center)
                            .padding(.top, 40)
                        }
                        .listRowBackground(Color.clear)
                        .listRowSeparator(.hidden)
                    } else {
                        ForEach(credits) { item in
                            ZStack {
                                CreditCardView(
                                    title: (item.title?.isEmpty ?? true) ? "Без названия" : item.title!,
                                    amount: item.totalAmount,
                                    monthlyPayment: item.monthlyPayment,
                                    date: formatDate(item.date),
                                    themeColor: getColor(for: item)
                                )
                                NavigationLink(destination: CreditDetailView(item: item)) {
                                    EmptyView()
                                }
                                .opacity(0)
                            }
                            .listRowBackground(Color.clear)
                            .listRowSeparator(.hidden)
                            .listRowInsets(EdgeInsets(top: 8, leading: 20, bottom: 8, trailing: 20))
                        }
                        .onDelete(perform: deleteItems)
                    }
                }
                .listStyle(.plain)
                .scrollContentBackground(.hidden)
                .background(Color.appBackground)
            }
            .navigationBarHidden(true)
        }
    }
    
    private func deleteItems(offsets: IndexSet) {
        withAnimation {
            offsets.map { credits[$0] }.forEach(viewContext.delete)
            try? viewContext.save()
        }
    }
    
    private func getColor(for item: CreditEntity) -> Color {
        if let title = item.title?.lowercased(), title.contains("ипотека") || title.contains("долг") {
            return .cardPink
        }
        return .cardGreen
    }
    
    private func formatDate(_ date: Date?) -> String {
        guard let date = date else { return "" }
        let formatter = DateFormatter()
        formatter.dateFormat = "dd.MM"
        return formatter.string(from: date)
    }
    
    private func formatCurrency(_ value: Double) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.groupingSeparator = " "
        return (formatter.string(from: NSNumber(value: value)) ?? "0") + " ₽"
    }
}
