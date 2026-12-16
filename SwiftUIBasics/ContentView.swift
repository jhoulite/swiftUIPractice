//
//  ContentView.swift
//  SwiftUIBasics
//
//  Created by Taku on 2026/12/7.
//

import SwiftUI

struct ContentView: View {
    let expenses: [Expense]
    var body: some View {
        VStack(spacing: .spaceNone) {
            VStack(alignment: .leading) {
                Text("目前全部支出總共是\n1,499 元")
                    .font(.title)
                    .fontWeight(.bold)
                    .foregroundStyle(.secondary)
            }
            .padding(.horizontal).padding(.bottom, .space20).padding(.top, .space20).padding(.leading)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color(.systemGroupedBackground))
            
            ExpenseList(expenses: expenses)
        }
    }
}

#Preview {
    ContentView(expenses: Expense.exampleData)
}
