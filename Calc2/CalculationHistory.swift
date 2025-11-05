//
//  CalculationHistory.swift
//  Calc2
//
//  Created by Sanya Chandel on 07/11/25.
//

import Foundation


//Conforms to Codable so it can be easily saved and restored from UserDefaults.
/*  codable-> swift protocol, codable is type alias for encodable and decodable
    
 It lets you serialize your calculation history (i.e., convert the array of CalculationHistory instances into JSON data) to store it in UserDefaults.
 */

struct CalculationHistory: Codable {
    let id: String
    let expression: String
    let result: String
    let date: Date
    
    
    //custom intializers
    init(expression: String, result: String) {
        self.id = UUID().uuidString
        self.expression = expression
        self.result = result
        self.date = Date()
    }
}

