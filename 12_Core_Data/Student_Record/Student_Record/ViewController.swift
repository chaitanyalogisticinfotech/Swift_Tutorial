//
//  ViewController.swift
//  Student_Record
//
//  Created by Chaitanya on 16/02/26.
//

import UIKit

class ViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {
    
    
    @IBOutlet weak var tableView: UITableView!
    
    var StudentArray: [Student] = []

    func fetchData() {
        StudentArray = databaseHelper.ShareInstance.fetchData()
        tableView.reloadData()
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return max(StudentArray.count, 1)
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "TableCell", for: indexPath) as! TableCell
        
        if StudentArray.isEmpty {
            // Show "No Record!" message
            cell.lblName.text = ""
            cell.lblEnr.text = "No Record!"
            cell.lblCGPA.text = ""
            cell.lblyear.text = ""
            cell.selectionStyle = .none
        } else {
            let student = StudentArray[indexPath.row]
            cell.lblName.text = student.name ?? ""
            cell.lblEnr.text = student.enrno ?? ""
            cell.lblCGPA.text = student.cgpa
            cell.lblyear.text = student.year ?? ""
            cell.selectionStyle = .default
        }

        return cell
    }
    
    func tableView(_ tableView: UITableView,
                   trailingSwipeActionsConfigurationForRowAt indexPath: IndexPath)
    -> UISwipeActionsConfiguration? {
        let Student = StudentArray[indexPath.row]
        
        let deleteAction = UIContextualAction(style: .destructive, title: "Delete") { _, _, completionHandler in
            databaseHelper.ShareInstance.delete(Student: Student)
            self.fetchData()
            completionHandler(true)
        }
        
        let editAction = UIContextualAction(style: .normal, title: "Edit") { _, _, completionHandler in
            self.showEditAlert(for: Student)
            completionHandler(true)
        }
        editAction.backgroundColor = .systemBlue
        
        let configuration = UISwipeActionsConfiguration(actions: [deleteAction, editAction])
        configuration.performsFirstActionWithFullSwipe = false
        return configuration
    }
    func showEditAlert(for Student: Student) {
        let alert = UIAlertController(title: "Edit Employee", message: "Update details", preferredStyle: .alert)
        alert.addTextField { $0.text = Student.name }
        alert.addTextField { $0.text = Student.enrno }
        alert.addTextField { $0.text = Student.cgpa }
        alert.addTextField { $0.text = Student.year }
        let updateAction = UIAlertAction(title: "Update", style: .default) { _ in
            let name = alert.textFields?[0].text ?? ""
            let enrno = alert.textFields?[1].text ?? ""
            let cgpa = alert.textFields?[2].text ?? ""
            let year = alert.textFields?[3].text ?? ""
            databaseHelper.ShareInstance.update(Student: Student,
                                                name: name, enrno: enrno, cgpa: cgpa, year: year)
            self.fetchData()
        }
        alert.addAction(updateAction)
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        present(alert, animated: true)
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.dataSource = self
        tableView.delegate = self
        fetchData()
        
    }
    
    @IBAction func NextPage(_ sender: Any) {
        let nextPage = storyboard?.instantiateViewController(withIdentifier: "InsertRecord") as! InsertRecord
        navigationController?.pushViewController(nextPage, animated: true)
    }
    
    
}

