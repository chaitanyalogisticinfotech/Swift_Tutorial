//
//  ViewController.swift
//  AlamofireDemo
//
//  Created by vijay on 09/02/26.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var myTableView: UITableView!
    var viewModelUser = UserViewModel()
    
    @IBAction func addUserTapped(_ sender: UIButton) {
        // Create alert
        let alert = UIAlertController(title: "Add New User", message: nil, preferredStyle: .alert)
        
        // Add text fields
        alert.addTextField { textField in
            textField.placeholder = "Name"
        }
        
        alert.addTextField { textField in
            textField.placeholder = "Email"
            textField.keyboardType = .emailAddress
        }
        
        // Add Cancel button
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel, handler: nil))
        
        // Add Save button
        alert.addAction(UIAlertAction(title: "Save", style: .default, handler: { _ in
            let name = alert.textFields?[0].text ?? ""
            let email = alert.textFields?[1].text ?? ""
            
            // Call your ViewModel function with input from alert
            self.viewModelUser.addUserAF(
                name: name,
                email: email
            )
        }))
        
        self.present(alert, animated: true, completion: nil)
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        myTableView.register(UINib(nibName: "UserCell", bundle: nil), forCellReuseIdentifier: "UserCell")
        viewModelUser.vc = self
        viewModelUser.getAllUserDataAF()
        
        myTableView.dataSource = self
        myTableView.delegate = self

        
    }
}

extension ViewController: UITableViewDelegate {

    func tableView(_ tableView: UITableView,
                   trailingSwipeActionsConfigurationForRowAt indexPath: IndexPath)
    -> UISwipeActionsConfiguration? {

        let deleteAction = UIContextualAction(style: .destructive,
                                              title: "Delete") { _, _, completion in

            let userId = self.viewModelUser.UserArr[indexPath.row].id ?? 0
            self.viewModelUser.deleteUserAF(id: userId, index: indexPath.row)
            completion(true)
        }

        let editAction = UIContextualAction(style: .normal, title: "Edit") { _, _, completion in
            let user = self.viewModelUser.UserArr[indexPath.row]
            
            // Create alert
            let alert = UIAlertController(title: "Edit User", message: nil, preferredStyle: .alert)
            
            // Add text fields
            alert.addTextField { textField in
                textField.placeholder = "Name"
                textField.text = user.name
            }
            
            alert.addTextField { textField in
                textField.placeholder = "Email"
                textField.text = user.email
                textField.keyboardType = .emailAddress
            }
            
            // Add Cancel button
            alert.addAction(UIAlertAction(title: "Cancel", style: .cancel, handler: nil))
            
            // Add Save button
            alert.addAction(UIAlertAction(title: "Save", style: .default, handler: { _ in
                let name = alert.textFields?[0].text ?? ""
                let email = alert.textFields?[1].text ?? ""
                
                self.viewModelUser.updateUserAF(
                    id: user.id ?? 0,
                    name: name,
                    email: email
                )
            }))
            
            self.present(alert, animated: true, completion: nil)
            completion(true)
        }

        
        return UISwipeActionsConfiguration(actions: [deleteAction, editAction])

    }
}


extension ViewController : UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        viewModelUser.UserArr.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "UserCell", for: indexPath) as? UserCell
        
        let modelUser = viewModelUser.UserArr[indexPath.row]
        
        cell?.lblName.text = modelUser.name
        cell?.lblEmail.text = modelUser.email
        return cell!
        
    }
    
}
