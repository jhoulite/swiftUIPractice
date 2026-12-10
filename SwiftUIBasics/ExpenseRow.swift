//
//  ExpenseRow.swift
//  SwiftUIBasics
//
//  Created by Taku on 2026/12/8.
//

import SwiftUI

struct ExpenseRow: View {
    let displayText: String
    var body: some View {
        HStack(alignment: .center, spacing: .space16) {
            Image(systemName: "fork.knife")
                .foregroundStyle(.black.opacity(0.6))
                .frame(width: 36, height: 36)
                .background(.defaultFoodPrimary)
                .clipShape(.circle)
            
            VStack(alignment: .leading) {
                Text("餐飲")// .type.rawvalue
                    .font(.typeText)
                Text(displayText)
                    .font(.noteText)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            VStack(alignment: .trailing, spacing: .space2) {
                Text("NT 50") //currency + .amount
                    .font(.amountText)
                    .foregroundStyle(.amountExpense)
                Text("14:32") //time of the date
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
        ExpenseRow(displayText: "乾麵")
        ExpenseRow(displayText: "牛肉麵")
    }
}
