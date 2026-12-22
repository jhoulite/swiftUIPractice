//
//  AddExpenseButton.swift
//  SwiftUIBasics
//
//  Created by Taku on 2026/12/21.
//

import SwiftUI
import DesignKit

struct AddExpenseButton: View {
    @Binding var expenses: [Expense]
    var body: some View {
        Button {
            expenses.append(.init(date: .now, type: .food , amount: 50))
        } label: {
           Text("+ New Expense")
                .fontWeight(.bold)
                .foregroundStyle(Color(red: 0x3F / 255, green: 0x5A / 255, blue: 0x62 / 255))
                .padding(EdgeInsets(top: .space8, leading: .space20, bottom: .space8, trailing: .space20))
                .background(Color(red: 224 / 255, green: 168 / 255, blue: 100 / 255))
                .clipShape(.rect(cornerRadius: 8))
        }
    }
}

#Preview {
    AddExpenseButton(expenses: .constant(Expense.exampleData))
}
