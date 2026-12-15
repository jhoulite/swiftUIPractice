//
//  ExpensesData.swift
//  SwiftUIBasics
//
//  Created by Taku on 2026/12/14.
//
import Foundation

extension Expense {
    private static let exampleDataArray: [Expense] = [
        .init(date: .now.addingTimeInterval(-60*60*24*3), type: .food, amount: 500),
        .init(date: .now.addingTimeInterval(-60*60*24), type: .food, amount: 70),
        .init(date: .now.addingTimeInterval(-60*60*18), type: .transportation, amount: 150),
        .init(date: .now.addingTimeInterval(-60*60*15), type: .entertainment, amount: 350),
        .init(date: .now.addingTimeInterval(-60*60*10), type: .dailyGoods, amount: 800, noteText: "菜菜跟洗劑"),
        .init(date: .now.addingTimeInterval(-(60*60 + 60*45)), type: .transportation, amount: 50),
        .init(date: .now, type: .food, amount: 175, noteText: "很多大麵包")
    ]
    
    static let exampleData = exampleDataArray.sorted(by: {
        $0.date > $1.date
    })
}
