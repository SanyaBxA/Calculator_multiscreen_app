//
//  HomeViewController.swift
//  Calc2
//
//  Created by Sanya Chandel on 07/11/25.
//

import UIKit

class HomeViewController: UIViewController {
    
  
    
    /* IBOutlet: lets you "see and change" UI elements from your code.
       IBAction: lets you "respond to" UI events with code.
     */
    
    @IBOutlet weak var calculatorButton: UIButton!
    
    @IBOutlet weak var historyButton: UIButton!
    

    @IBAction func calculatorButtonTapped(_ sender: UIButton) {
        
        //This line tells the app to find the Calculator view controller using its Storyboard ID, and then push it onto the navigation stack so it appears.
        if let calculatorVC = storyboard?.instantiateViewController(withIdentifier: "CalculatorViewController") as? ViewController {
                    navigationController?.pushViewController(calculatorVC, animated: true)
                }
        
    }
    
  
    
    @IBAction func historyButtonTapped(_ sender: UIButton) {
        if let historyVC = storyboard?.instantiateViewController(withIdentifier: "HistoryViewController") as? HistoryViewController {
                    navigationController?.pushViewController(historyVC, animated: true)
                }
    }
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        title = "Calculator App"
    }
}


/*
 The buttons on the Home screen are connected to their destinations by creating IBAction handlers, which instantiate the corresponding view controller (using their Storyboard IDs) and then push those screens onto the navigation stack.
 */
