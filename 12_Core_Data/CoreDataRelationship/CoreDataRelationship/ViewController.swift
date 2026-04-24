//
//  ViewController.swift
//  CoreDataRelationship
//
//  Created by Chaitanya on 16/02/26.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var tableView: UITableView!
    
    var singers: [Singer] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        tableView.delegate = self
        tableView.dataSource = self
        
        singers = databaseHelper.shared.fetchSingers()
        
    }
   
    @IBAction func addSingerTapped(_ sender: UIButton) {
        
        let alert = UIAlertController(title: "Add Singer",
                                      message: nil,
                                      preferredStyle: .alert)
        
        alert.addTextField { textField in
            textField.placeholder = "Enter singer name"
        }
        
        let saveAction = UIAlertAction(title: "Save", style: .default) { _ in
            
            guard let name = alert.textFields?.first?.text,
                  !name.trimmingCharacters(in: .whitespaces).isEmpty else { return }
            
            databaseHelper.shared.addSinger(name: name)
            self.singers = databaseHelper.shared.fetchSingers()
            self.tableView.reloadData()
        }
        
        alert.addAction(saveAction)
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        
        self.present(alert, animated: true)
    }
    
}

extension ViewController: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView,
                   numberOfRowsInSection section: Int) -> Int {
        return singers.count
    }
    
    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = tableView.dequeueReusableCell(withIdentifier: "SingerCell", for: indexPath)
        
        cell.textLabel?.text = singers[indexPath.row].name
        return cell
    }
    
    func tableView(_ tableView: UITableView,
                   didSelectRowAt indexPath: IndexPath) {
        
        let vc = storyboard?.instantiateViewController(withIdentifier: "SongListVC") as! SongListVC
        vc.selectedSinger = singers[indexPath.row]
        navigationController?.pushViewController(vc, animated: true)
    }
    
    // Swipe Delete
    func tableView(_ tableView: UITableView,
                   commit editingStyle: UITableViewCell.EditingStyle,
                   forRowAt indexPath: IndexPath) {
        
        if editingStyle == .delete {
            databaseHelper.shared.deleteSinger(singers[indexPath.row])
            singers.remove(at: indexPath.row)
            tableView.deleteRows(at: [indexPath], with: .automatic)
        }
    }
}
