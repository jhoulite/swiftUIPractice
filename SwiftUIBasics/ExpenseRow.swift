//
//  ExpenseRow.swift
//  SwiftUIBasics
//
//  Created by Taku on 2026/12/8.
//

import SwiftUI

struct ExpenseRow: View {
    var body: some View {
        HStack(alignment: .center, spacing: 16) {
            Image(systemName: "fork.knife")
                .foregroundStyle(.white)
                .frame(width: 36, height: 36)
                .background(.blue)
                .clipShape(.circle)
            
            VStack(alignment: .leading) {
                Text("餐飲") // .type.rawvalue
                Text("乾麵")
                    .font(.caption)// .displayText
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            VStack(alignment: .trailing, spacing: 2) {
                Text("NT 50") //currency + .amount
                    .font(.subheadline)
                    .foregroundStyle(Color.pink)
                Text("14:32") //time of the date
                    .font(.caption2)
                    .foregroundStyle(.placeholder)
            }
        }
        .padding(EdgeInsets(top: 8, leading: 16, bottom: 8, trailing: 16))
        .background(.gray.opacity(0.1))
    }
}

#Preview {
    ExpenseRow()
}
