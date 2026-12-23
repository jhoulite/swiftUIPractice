//
//  ExpenseRow.swift
//  SwiftUIBasics
//
//  Created by Taku on 2026/12/8.
//

import SwiftUI
import DesignKit

struct ExpenseRow: View {
    let expense: Expense
    var body: some View {
        HStack(alignment: .center, spacing: .space16) {
            CategoryIcon(iconName: expense.type.symbolName, capColor: expense.type.typeCircleColor, iconColor: expense.type.iconColor)
            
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
    }
}

#Preview {
    ExpenseRow(expense: Expense.exampleData[0])
}
