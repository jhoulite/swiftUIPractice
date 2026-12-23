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
        case .food: "categoryFood"
        case .transportation: "categoryTransportation"
        case .entertainment: "categoryEntertainment"
        case .dailyGoods: "categoryDailyfood"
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
    
    var iconColor: Color {
        switch self {
        case .food: .defaultFoodIconPrimary
        case .transportation: .defaultTransportationIconPrimary
        case .entertainment: .defaultEntertainmentIconPrimary
        case .dailyGoods: .defaultDailyGoodsIconPrimary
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
