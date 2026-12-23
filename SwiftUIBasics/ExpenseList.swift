//
//  ExpenseList.swift
//  SwiftUIBasics
//
//  Created by Taku on 2026/12/15.
//

import SwiftUI
import DesignKit

struct ExpenseList: View {
    let expenses: [Expense]
    var expensesSortedByDate: [Expense] { expenses.sorted(by: { $0.date > $1.date }) }
    var expensesByDay: [Date: [Expense]] { Dictionary(grouping: expensesSortedByDate, by: { $0.day }) }
    var days: [Date] { expensesByDay.keys.sorted(by: { $0 > $1 }) }
    
    func sectionTitle(for day: Date) -> String {
        if Calendar.current.isDateInToday(day) {
            return "今天"
        } else if Calendar.current.isDateInYesterday(day) {
            return "昨天"
        } else {
            return day.formatted(.dateTime.month().day().weekday())
        }
    }
    
    var body: some View {
        List {
            ForEach(days, id: \.self) { day in
                Section(sectionTitle(for: day)) {
                    ForEach(expensesByDay[day] ?? []) { singleExpense in
                            ExpenseRow(expense: singleExpense)
                            .listRowInsets(EdgeInsets())
                            .listRowSeparator(.hidden)
                            .listRowBackground(Color.rowBackground)
                    }
                }
            }
        }
        .listStyle(.insetGrouped)
        .scrollContentBackground(.hidden)
        .background(.appBackground)
    }
}

#Preview {
    ExpenseList(expenses: Expense.exampleData)
}
