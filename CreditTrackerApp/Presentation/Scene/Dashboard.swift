//
//  Dashboard.swift
//  CreditTrackerApp
//
//  Created by Stepan Tretyakov on 23.01.2026.
//

import SwiftUI
internal import CoreData

struct DashboardView: View {
    // Получаем контекст базы данных для удаления
    @Environment(\.managedObjectContext) private var viewContext
    
    // Запрос данных (Сортировка: Сначала новые)
    @FetchRequest(
        sortDescriptors: [NSSortDescriptor(keyPath: \CreditEntity.date, ascending: false)],
        animation: .default)
    private var credits: FetchedResults<CreditEntity>
    
    // Подсчет общей суммы
    private var totalDebt: Double {
        credits.reduce(0) { $0 + $1.totalAmount }
    }
    
    var body: some View {
        NavigationView {
            ZStack {
                Color.appBackground.ignoresSafeArea()
                
                // Используем List вместо ScrollView для поддержки свайпов
                List {
                    // --- Секция ХЕДЕРА (Сумма) ---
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
                                // Кнопка "+"
                                NavigationLink(destination: AddCreditView()) {
                                    Image(systemName: "plus")
                                        .font(.system(size: 20, weight: .bold))
                                        .foregroundColor(.black)
                                        .frame(width: 44, height: 44)
                                        .background(Color.cardYellow)
                                        .clipShape(Circle())
                                }
                                .buttonStyle(PlainButtonStyle()) // Чтобы клик не срабатывал на всю ячейку
                            }
                            
                            HStack {
                                Text("Долги")
                                    .font(.cygreBlack(20))
                                    .foregroundColor(.white)
                                Spacer()
                                Text("свайп для удаления") // Подсказка
                                    .font(.cygreRegular(12))
                                    .foregroundColor(.gray.opacity(0.5))
                            }
                        }
                        .padding(.top, 10)
                        .padding(.bottom, 10)
                    }
                    .listRowBackground(Color.clear) // Прозрачный фон ячейки
                    .listRowSeparator(.hidden)      // Убираем линии
                    .listRowInsets(EdgeInsets(top: 0, leading: 20, bottom: 0, trailing: 20)) // Отступы
                    
                    // --- Секция СПИСКА ---
                    if credits.isEmpty {
                        // Заглушка, если пусто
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
                        // Реальные данные
                        ForEach(credits) { item in
                            ZStack {
                                // Карточка
                                CreditCardView(
                                    title: item.title ?? "Без названия",
                                    amount: item.totalAmount,
                                    monthlyPayment: item.monthlyPayment,
                                    date: formatDate(item.date),
                                    themeColor: getColor(for: item)
                                )
                                // Ссылка на детали (невидимая, поверх карточки)
                                NavigationLink(destination: Text("Детали кредита: \(item.title ?? "")")) {
                                    EmptyView()
                                }
                                .opacity(0)
                            }
                            .listRowBackground(Color.clear)
                            .listRowSeparator(.hidden)
                            .listRowInsets(EdgeInsets(top: 8, leading: 20, bottom: 8, trailing: 20))
                        }
                        .onDelete(perform: deleteItems) // <--- ВОТ ОНО! УДАЛЕНИЕ СВАЙПОМ
                    }
                }
                .listStyle(.plain) // Стиль списка
                .scrollContentBackground(.hidden) // Убираем серый фон списка
                .background(Color.appBackground)  // Ставим наш черный фон
            }
            .navigationBarHidden(true)
        }
    }
    
    // Логика удаления
    private func deleteItems(offsets: IndexSet) {
        withAnimation {
            offsets.map { credits[$0] }.forEach(viewContext.delete)
            do {
                try viewContext.save()
            } catch {
                print("Ошибка удаления: \(error)")
            }
        }
    }
    
    // Цвета
    private func getColor(for item: CreditEntity) -> Color {
        if let title = item.title?.lowercased(), title.contains("ипотека") || title.contains("долг") {
            return .cardPink
        }
        return .cardGreen
    }
    
    // Формат даты
    private func formatDate(_ date: Date?) -> String {
        guard let date = date else { return "" }
        let formatter = DateFormatter()
        formatter.dateFormat = "dd.MM"
        return formatter.string(from: date)
    }
    
    // Формат денег
    private func formatCurrency(_ value: Double) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.groupingSeparator = " "
        return (formatter.string(from: NSNumber(value: value)) ?? "0") + " ₽"
    }
}

#Preview {
    DashboardView()
}
