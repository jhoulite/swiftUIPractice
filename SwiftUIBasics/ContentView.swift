//
//  ContentView.swift
//  SwiftUIBasics
//
//  Created by Taku on 2026/12/7.
//

import SwiftUI

struct ContentView: View {
    @State private var expenses: [Expense] = Expense.exampleData
    var totalAmount: Int {
        let expensesWithOnlyAmounts: [Int] = expenses.map { $0.amount }
        return expensesWithOnlyAmounts.reduce(0){ currentTotal, newValue in currentTotal + newValue }
        // 也常見為 reduce(0, +)
    }
    
    var body: some View {
        VStack(spacing: .spaceNone) {
            VStack(alignment: .leading) {
                Text("目前全部支出總共是\n\(totalAmount) 元")
                    .font(.title)
                    .fontWeight(.bold)
                    .foregroundStyle(.secondary)
                Button("加一筆") {
                    expenses.append(.init(date: .now, type: .food, amount: 50))
                }
            }
            .padding(.horizontal).padding(.bottom, .space20).padding(.top, .space20).padding(.leading)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color(.systemGroupedBackground))
            
            ExpenseList(expenses: expenses)
        }
    }
}

#Preview {
    ContentView()
}
