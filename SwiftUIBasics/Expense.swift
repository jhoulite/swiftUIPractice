//
//  Expense.swift
//  SwiftUIBasics
//
//  Created by Taku on 2026/12/10.
//
import Foundation

enum ExpenseType: String {
    case food = "餐飲"
    case transportation = "交通"
    case entertainment = "娛樂"
    case dailyGoods = "日用品"
    
    var symbolName: String {
        switch self {
            
        case .food: return "fork.knife"
        case .transportation: return "cablecar.fill"
        case .entertainment: return "popcorn.fill"
        case .dailyGoods: return "cart.fill"
            
        }
    }
}

struct Expense {
    var type: ExpenseType
    var amount: Int
    var noteText: String?
}
