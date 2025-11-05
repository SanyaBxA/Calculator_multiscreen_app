//
//  Calculator.swift
//  Calc2
//
//  Created by Sanya Chandel on 06/11/25.
//

import Foundation

enum Operation: String {
    case Add = "+"
    case Subtract = "-"
    case Multiply = "*"
    case Divide = "/"
    case NULL = "Null"
}



/* mutating keyword-
 used to indicate that the method modifies the instance's properties.
 
 By default, structs and enums in Swift are immutable inside their methods, meaning they cannot change their own properties unless the method is marked as mutating
 
 Because structs are value types (copied on assignment), the mutating keyword ensures that the changes happen to the actual instance the method is called on, and not just a temporary copy.
 
 */

protocol Calculatable {
    mutating func inputNumber(_ number: String)
    mutating func setOperation(_ operation: Operation)
    mutating func calculate()
    mutating func clear()
}


struct Calculator  {
    
    
    //private(set) means variable can only be changed inside struct, but can be reacg from outside.
    private(set) var expression: String = ""
    private(set) var currentNumber: String = ""
    private(set) var leftValue: String = ""
    private(set) var rightValue: String = ""
    private(set) var result: String = ""
    private(set) var currentOperation: Operation = .NULL
    private(set) var isResultDisplayed: Bool = false
    
    
    //computed property->
    var displayText: String {
        if isResultDisplayed {
            return result
        }
        return expression.isEmpty ? "0" : expression
    }
}
    
    
   extension Calculator: Calculatable {
       
       mutating func inputNumber(_ number: String) {
           if isResultDisplayed {
               currentNumber = ""
                       expression = ""
                       isResultDisplayed = false
           }
           if currentNumber.count < 9 {
               currentNumber += number
               expression += number
           }
       }
       
       
       
       //Handles when user presses +, -, ×, ÷
       mutating func setOperation(_ operation: Operation) {
           
           if isResultDisplayed {
                   isResultDisplayed = false // Don't clear, use result as new leftValue
               }
           
           if !currentNumber.isEmpty {
               if currentOperation != .NULL {
                   performOperation()
               } else {
                   leftValue = currentNumber
               }
               currentNumber = ""
           }
           currentOperation = operation
           expression += operation.rawValue
       }
       
       
       //Handles when user presses "="
       mutating func calculate() {
           // Evaluate using NSExpression for correct order of operations
           if !expression.isEmpty {
               let expr = NSExpression(format: expression)
               if let value = expr.expressionValue(with: nil, context: nil) as? NSNumber {
                   result = "\(value)"
                   isResultDisplayed = true
               } else {
                   result = "Error"
               }
           }
       }
       
       
       mutating func clear() {
           expression = ""
           currentNumber = ""
           leftValue = ""
           rightValue = ""
           result = ""
           currentOperation = .NULL
           isResultDisplayed = false
       }
       
       
       // Private helper function inside extension — note `private` works inside extensions too.
       mutating func performOperation() {
           guard let left = Double(leftValue), let right = Double(rightValue) else {
               result = "Error"
               return
           }
           switch currentOperation {
           case .Add:
               result = "\(left + right)"
           case .Subtract:
               result = "\(left - right)"
           case .Multiply:
               result = "\(left * right)"
           case .Divide:
               result = right != 0 ? "\(left / right)" : "DivideError"
           case .NULL:
               result = currentNumber
           }
           leftValue = result
           currentNumber = ""
       }
}
