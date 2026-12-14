//
//  ExpenseRow.swift
//  SwiftUIBasics
//
//  Created by Taku on 2026/12/8.
//

import SwiftUI

struct ExpenseRow: View {
    let expense: Expense
    var body: some View {
        HStack(alignment: .center, spacing: .space16) {
            Image(systemName: expense.type.symbolName)
                .foregroundStyle(.black.opacity(0.6))
                .frame(width: 36, height: 36)
                .background(expense.type.typeCircleColor)
                .clipShape(.circle)
            
            VStack(alignment: .leading) {
                Text(expense.type.rawValue)
                    .font(.typeText)
                if let expenseNoteText = expense.noteText {
                    Text(expenseNoteText)
                        .font(.noteText)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            VStack(alignment: .trailing, spacing: .space2) {
                Text("NT \(expense.amount)")
                    .font(.amountText)
                    .foregroundStyle(.amountExpense)
                Text(expense.date, format: .dateTime.hour().minute())
                    .font(.timeText)
                    .foregroundStyle(.placeholder)
            }
        }
        .padding(EdgeInsets(top: .space8, leading: .space16, bottom: .space8, trailing: .space16))
        .background(.defaultFoodPrimary.opacity(0.1))
    }
}

#Preview {
    VStack(spacing: .space2) {
        ForEach(Expense.exampleData) { expense in
            ExpenseRow(expense: expense)
        }
    }
}
