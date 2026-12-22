//
//  Expense.swift
//  SwiftUIBasics
//
//  Created by Taku on 2026/12/10.
//
import Foundation
import SwiftUI
import DesignKit

enum ExpenseType: String {
    case food = "餐飲"
    case transportation = "交通"
    case entertainment = "娛樂"
    case dailyGoods = "日用品"
    
    var symbolName: String {
        switch self {
        case .food: "fork.knife"
        case .transportation: "cablecar.fill"
        case .entertainment: "popcorn.fill"
        case .dailyGoods: "cart.fill"
        }
    }
    
    var typeCircleColor: Color {
        switch self {
        case .food: .defaultFoodPrimary
        case .transportation: .defaultTransportationPrimary
        case .entertainment: .defaultEntertainmentPrimary
        case .dailyGoods: .defaultDailyGoodsPrimary
        }
    }
}

struct Expense: Identifiable {
    let id: UUID = UUID()
    var date: Date
    var day: Date { Calendar.current.startOfDay(for: self.date) }
    var type: ExpenseType
    var amount: Int
    var noteText: String?
}
