//
//  ViewController.swift
//  Calc2
//
//  Created by Sanya Chandel on 05/11/25.
//

import UIKit

class ViewController: UIViewController {
    
    
    
    
    @IBOutlet weak var outputLbl: UILabel!
    
    @IBOutlet weak var saveButton: UIButton!
    
    var calculator = Calculator()
    
    @IBAction func numberPressed(_ sender: UIButton) {
        
       
                
        calculator.inputNumber("\(sender.tag)")
        outputLbl.text = calculator.displayText
    }
    
    
    @IBAction func allClear(_ sender: UIButton) {
     
        calculator.clear()
        outputLbl.text = "0"
    }
    
    
    
    @IBAction func equalPressed(_ sender: UIButton) {
      
        calculator.calculate()
        outputLbl.text = calculator.displayText
    }
    
    
    @IBAction func dividePressed(_ sender: UIButton) {
        
        calculator.setOperation(.Divide)
        outputLbl.text = calculator.displayText
    }
    
    
    @IBAction func multiplyPressed(_ sender: UIButton) {
       
        calculator.setOperation(.Multiply)
        outputLbl.text = calculator.displayText
    }
    
    
    @IBAction func minusPressed(_ sender: Any) {
        
        calculator.setOperation(.Subtract)
        outputLbl.text = calculator.displayText
    }
    
    
    @IBAction func addPressed(_ sender: UIButton) {
       
        calculator.setOperation(.Add)
        outputLbl.text = calculator.displayText
    }
    
    
    
    
    @IBAction func saveButtonTapped(_ sender: UIButton) {
        
        // Capture the expression and result BEFORE they might change
        let expressionToSave = calculator.expression
        let resultToSave = calculator.result
        
        // Check if we have valid data
        guard calculator.isResultDisplayed,
              !resultToSave.isEmpty,
              !expressionToSave.isEmpty else {
            print("Nothing to save")
            print("Expression: '\(calculator.expression)'")
            print("Result: '\(calculator.result)'")
            return
        }
        
        
        
        // Save to history
        do {
            try HistoryManager.shared.saveCalculation(expression: expressionToSave, result: resultToSave)
            let alert = UIAlertController(title: "Saved!", message: "Calculation saved to history", preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "OK", style: .default))
            present(alert, animated: true)
            saveButton.isEnabled = false
        } catch {
            let alert = UIAlertController(title: "Error", message: "Failed to save calculation", preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "OK", style: .default))
            present(alert, animated: true)
        }
    
        
    }
    
    // Helper function to enable/disable save button
        private func updateSaveButton() {
            saveButton.isEnabled = calculator.isResultDisplayed && !calculator.result.isEmpty
        }
    
}



