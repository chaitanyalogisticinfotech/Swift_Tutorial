//
//  detailsScreen.swift
//  CoreData_Demo
//
//  Created by Chaitanya on 16/02/26.
//

import UIKit

class detailsScreen: UIViewController, UITableViewDataSource, UITableViewDelegate {

    @IBOutlet weak var tableView: UITableView!

    var employeeArray: [Employee] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()

        tableView.dataSource = self
        tableView.delegate = self
        
        fetchData()
    }
    
    func fetchData() {
        employeeArray = databaseHelper.ShareInstance.fetchData()
        tableView.reloadData()
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return employeeArray.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = tableView.dequeueReusableCell(withIdentifier: "TableCell", for: indexPath) as! TableCell
        
        let data = employeeArray[indexPath.row]
        
        cell.lblName.text = data.name ?? ""
        cell.lblEmail.text = data.email ?? ""
        cell.lblMobile.text = data.mobile_number ?? ""
        cell.lblAddress.text = data.address ?? ""
        return cell
    }
    
    func tableView(_ tableView: UITableView,
                   trailingSwipeActionsConfigurationForRowAt indexPath: IndexPath)
    -> UISwipeActionsConfiguration? {
        
        let employee = employeeArray[indexPath.row]
        
        let deleteAction = UIContextualAction(style: .destructive,
                                               title: "Delete") { (_, _, completionHandler) in
            
            databaseHelper.ShareInstance.delete(employee: employee)
            
            self.employeeArray.remove(at: indexPath.row)
            tableView.deleteRows(at: [indexPath], with: .automatic)
            self.fetchData()
            completionHandler(true)
        }
        
        let editAction = UIContextualAction(style: .normal,
                                            title: "Edit") { (_, _, completionHandler) in
            
            self.showEditAlert(for: employee)
            completionHandler(true)
        }
        
        editAction.backgroundColor = .systemBlue
        
        let configuration = UISwipeActionsConfiguration(actions: [deleteAction, editAction])
        return configuration
    }
    
    func showEditAlert(for employee: Employee) {
        
        let alert = UIAlertController(title: "Edit Employee",
                                      message: "Update details",
                                      preferredStyle: .alert)
        
        alert.addTextField { $0.text = employee.name }
        alert.addTextField { $0.text = employee.email }
        alert.addTextField { $0.text = employee.mobile_number }
        alert.addTextField { $0.text = employee.address }
        
        let updateAction = UIAlertAction(title: "Update", style: .default) { _ in
            
            let name = alert.textFields?[0].text ?? ""
            let email = alert.textFields?[1].text ?? ""
            let mobile = alert.textFields?[2].text ?? ""
            let address = alert.textFields?[3].text ?? ""
            
            databaseHelper.ShareInstance.update(employee: employee,
                                                 name: name,
                                                 email: email,
                                                 mobile: mobile,
                                                 address: address)
            
            self.fetchData()   // reload table
        }
        
        let cancelAction = UIAlertAction(title: "Cancel", style: .cancel)
        
        alert.addAction(updateAction)
        alert.addAction(cancelAction)
        
        present(alert, animated: true)
    }

}


