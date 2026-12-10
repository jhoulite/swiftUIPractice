//
//  ContentView.swift
//  SwiftUIBasics
//
//  Created by Taku on 2026/12/7.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: .space20) {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("今天的支出總共是 1,499 元")
                .font(.largeTitle)
                .fontWeight(.bold)
                .foregroundStyle(.secondary)
        }
        .padding(.horizontal).padding(.bottom, .space20)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
        .background(Color(.secondarySystemBackground))
    }
}

#Preview {
    ContentView()
}
