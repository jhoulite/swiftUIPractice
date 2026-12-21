//
//  AddExpenseButton.swift
//  SwiftUIBasics
//
//  Created by Taku on 2026/12/21.
//

import SwiftUI

struct AddExpenseButton: View {
    @Binding var expenses: [Expense]
    var body: some View {
        Button("加一筆") {
            expenses.append(.init(date: .now, type: .food , amount: 50))
        }
    }
}

#Preview {
    AddExpenseButton(expenses: .constant(Expense.exampleData))
}
