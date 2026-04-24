//
//  ViewController.swift
//  ShoppingList
//
//  Created by vijay on 22/01/26.
//

import UIKit

class ViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {
    
    var shoppingList = [String]()
    var selectArr = [String]()
    var editingIndex:Int?
    
    @IBOutlet weak var txtInputItems: UITextField!
    
    @IBOutlet weak var lblError: UILabel!
    @IBOutlet weak var myTable: UITableView!
    
    
    @IBAction func addItems(_ sender: UIButton) {
        if let item = txtInputItems.text, !item.isEmpty {
            insertItems(text: item)
        }else{
            lblError.text = "*Please fill the Input"
            lblError.isHidden = false
        }
        
    }
    
    
    func insertItems(text: String?) {
        guard let text = text, !text.isEmpty else { return }

        if let index = editingIndex {
            shoppingList[index] = text
            editingIndex = nil
        } else {
            shoppingList.append(text)
        }

        txtInputItems.text = ""
        lblError.isHidden = true
        myTable.reloadData()
    }

    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        print("Return Count",shoppingList)
        return shoppingList.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let TableViewCell = tableView.dequeueReusableCell(withIdentifier: "TableViewCell", for: indexPath)
        TableViewCell.textLabel?.text = shoppingList[indexPath.row]
        print("Display items in table",shoppingList)
        return TableViewCell
    }
    
    func tableView(_ tableView: UITableView, leadingSwipeActionsConfigurationForRowAt indexPath: IndexPath) -> UISwipeActionsConfiguration? {
        let index = indexPath.row
        
        
        let edit = UIContextualAction(style: .normal, title: "Edit"){_,_,_ in
            print("Edit Button Activate")
            self.txtInputItems.text = self.shoppingList[index]
            self.editingIndex = index
                        
        }
        let delete = UIContextualAction(style: .destructive, title: "Delete"){_,_,_ in
            print("Delete Button Activate")
            self.shoppingList.remove(at: index)
            self.myTable.reloadData()
        }
        
        let swipe = UISwipeActionsConfiguration(actions: [edit, delete])
        
        return swipe
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        selectAndDeselectCell(tableView, indexPath)
        print("Select Row")
    }
    
    func tableView(_ tableView: UITableView, didDeselectRowAt indexPath: IndexPath) {
        selectAndDeselectCell(tableView, indexPath)
        print("Deselect Row")
    }
    
    func selectAndDeselectCell(_ tableView: UITableView, _ indexPath: IndexPath){
        self.selectArr.removeAll()
        if let arr = tableView.indexPathsForSelectedRows{
            print(arr)
        }
    }
    
    
    
    @IBAction func ClearSelectedItem(_ sender: UIButton) {
        guard let selectedIndexPaths = myTable.indexPathsForSelectedRows else {
            return
        }

        for indexPath in selectedIndexPaths {
            myTable.deselectRow(at: indexPath, animated: true)
        }
        
    }z
    
    @IBAction func deleteSelectedItem(_ sender: UIButton) {
        guard let selectedIndexPaths = myTable.indexPathsForSelectedRows else {
              return
          }
        
//          let sortedIndexPaths = selectedIndexPaths.sorted { $0.row > $1.row }

          for indexPath in sortedIndexPaths {
              shoppingList.remove(at: indexPath.row)
          }

          myTable.deleteRows(at: sortedIndexPaths, with: .automatic)
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.myTable.isEditing = true
        self.myTable.allowsMultipleSelectionDuringEditing = true
        
    }


}

