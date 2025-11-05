//
//  HistoryManager.swift
//  Calc2
//
//  Created by Sanya Chandel on 07/11/25.
//

import Foundation

protocol HistoryManageable {
    func saveCalculation(expression: String, result: String) throws
    func loadHistory() throws -> [CalculationHistory]
    func deleteHistory(at index: Int) throws
    func clearAllHistory() throws
}

class HistoryManager {
    
    // Singleton - only one instance exists in the entire app
    static let shared = HistoryManager()
    
    private let historyKey = "calculationHistory"
    
    // Private init prevents creating multiple instances
    private init() {}
}

extension HistoryManager: HistoryManageable {
    
    func saveCalculation(expression: String, result: String) throws {
           var history = try loadHistory()
           let newEntry = CalculationHistory(expression: expression, result: result)
           history.insert(newEntry, at: 0)
           let data = try JSONEncoder().encode(history)
           UserDefaults.standard.set(data, forKey: historyKey)
       }
    
    func loadHistory() throws -> [CalculationHistory] {
            guard let savedData = UserDefaults.standard.data(forKey: historyKey) else {
                return []
            }
            return try JSONDecoder().decode([CalculationHistory].self, from: savedData)
        }
    
    func deleteHistory(at index: Int) throws {
            var history = try loadHistory()
            guard index < history.count else { return }
            history.remove(at: index)
            let data = try JSONEncoder().encode(history)
            UserDefaults.standard.set(data, forKey: historyKey)
        }
    
    func clearAllHistory() throws {
           UserDefaults.standard.removeObject(forKey: historyKey)
       }
}
    
