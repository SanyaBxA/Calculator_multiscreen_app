//
//  HistoryViewController.swift
//  Calc2
//
//  Created by Sanya Chandel on 07/11/25.
//

import UIKit

class HistoryViewController: UIViewController {
    
    
            
   
    @IBOutlet weak var tableView: UITableView!
    
   
        
    @IBOutlet weak var emptyStateLabel: UILabel!
    
    
    
 
    
    private var historyData: [CalculationHistory] = []

       override func viewDidLoad() {
           super.viewDidLoad()

           title = "History"
           setupTableView()
           loadData()

           emptyStateLabel.translatesAutoresizingMaskIntoConstraints = false
           NSLayoutConstraint.activate([
               emptyStateLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
               emptyStateLabel.centerYAnchor.constraint(equalTo: view.centerYAnchor)
           ])

           navigationItem.rightBarButtonItem = UIBarButtonItem(title: "Clear All", style: .plain, target: self, action: #selector(clearAllTapped))
       }
    
    override func viewWillAppear(_ animated: Bool) {
           super.viewWillAppear(animated)
           loadData() // Reload when screen appears
       }
    
    
    private func setupTableView() {
           tableView.delegate = self  //how the table view behaves and responds to user interactions, such as row selections, swipe actions, etc.
           tableView.dataSource = self //provides the data/content the table will display
           
    }

    private func loadData() {
        do {
            historyData = try HistoryManager.shared.loadHistory()
            let isEmpty = historyData.isEmpty
            emptyStateLabel.isHidden = !isEmpty
            tableView.isHidden = isEmpty
            tableView.reloadData()
        } catch {
            print("Failed to load history: \(error)")
            emptyStateLabel.isHidden = false
            tableView.isHidden = true
            emptyStateLabel.text = "Failed to load history."
            // Optionally, show an alert to the user here
        }
    }

    
    
    
    
    @objc func clearAllTapped() {
        let alert = UIAlertController(title: "Clear All History?", message: "This cannot be undone.", preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
            alert.addAction(UIAlertAction(title: "Clear", style: .destructive) { _ in
                do {
                    try HistoryManager.shared.clearAllHistory()
                    self.loadData()
                } catch {
                    print("Failed to clear history: \(error)")
                    // Optionally, show an alert to the user here
                }
            })
            present(alert, animated: true)
      }
  }
    
extension HistoryViewController: UITableViewDataSource, UITableViewDelegate {

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
      
        return historyData.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {

        let cell = tableView.dequeueReusableCell(withIdentifier: "cell") ??
                    UITableViewCell(style: .subtitle, reuseIdentifier: "cell")

        let calculation = historyData[indexPath.row]
        cell.textLabel?.text = calculation.expression
        cell.detailTextLabel?.text = "= \(calculation.result)"

        return cell
    }

    
    
    func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle,
                       forRowAt indexPath: IndexPath) {
        if editingStyle == .delete {
                do {
                    try HistoryManager.shared.deleteHistory(at: indexPath.row)
                    loadData()
                } catch {
                    print("Failed to delete history entry: \(error)")
                    // Optionally, show an alert to the user here
                }
            }
        }

        func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
            return 56
        }

    
    
    
}







