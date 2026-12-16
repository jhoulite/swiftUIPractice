//
//  SwiftUIBasicsApp.swift
//  SwiftUIBasics
//
//  Created by Taku on 2026/12/7.
//

import SwiftUI

@main
struct SwiftUIBasicsApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView(expenses: Expense.exampleData)
        }
    }
}
