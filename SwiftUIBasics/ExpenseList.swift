//
//  ExpenseList.swift
//  SwiftUIBasics
//
//  Created by Taku on 2026/12/15.
//

import SwiftUI

struct ExpenseList: View {
    let expenses: [Expense]
    var body: some View {
        List {
            ForEach(expenses) { singleExpense in
                ExpenseRow(expense: singleExpense)
                    .listRowSeparator(.hidden)
                    .listRowInsets(EdgeInsets())
            }
        }
        .listStyle(.insetGrouped)
    }
}

#Preview {
    ExpenseList(expenses: Expense.exampleData)
}
