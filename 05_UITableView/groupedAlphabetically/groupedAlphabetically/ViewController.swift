//
//  ViewController.swift
//  groupedAlphabetically
//
//  Created by vijay on 22/01/26.
//

import UIKit

class ViewController: UIViewController, UITableViewDataSource, UITableViewDelegate, UISearchBarDelegate  {
    
    
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var searchBar: UISearchBar!
    
    var items = [String]()
    var filteredItems = [String]()
    var groupedItems = [String: [String]]()
    var sectionTitles = [String]()
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        tableView.dataSource = self
        tableView.delegate = self
        searchBar.delegate = self

        items = ["Apple", "Banana", "Orange", "Grapes", "Mango", "Pineapple", "Strawberry", "Blueberry", "Raspberry", "Blackberry", "Cherry", "Peach", "Plum", "Apricot", "Kiwi", "Lemon", "Lime", "Grapefruit", "Pomegranate", "Fig", "Date", "Guava", "Papaya", "Passionfruit", "Dragonfruit", "Lychee", "Rambutan", "Starfruit", "Coconut", "Avocado", "Olive", "Almond", "Walnut", "Pecan", "Cashew", "Peanut", "Pistachio", "Macadamia", "Hazelnut", "Brazil Nut", "Pumpkin Seed", "Sunflower Seed", "Sesame Seed", "Chia Seed", "Flax Seed", "Hemp Seed", "Quinoa", "Amaranth", "Millet", "Sorghum", "Spelt", "Rye", "Oats", "Barley"]
        groupData(items: items)
        
    }
    
    func groupData(items: [String]) {
        groupedItems.removeAll()
        for item in items{
            let firstLetter = String(item.prefix(1)).uppercased()
            if groupedItems[firstLetter] == nil {
                groupedItems[firstLetter] = [item]
            }else {
                groupedItems [firstLetter]?.append (item)
            }
        }
        
        sectionTitles = groupedItems.keys.sorted()
        tableView.reloadData()
        
    }
    
    func numberOfSections(in tableView: UITableView) -> Int{
        return sectionTitles.count
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        let title = sectionTitles[section]
        return groupedItems[title]?.count ?? 0
    }
    func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? {
        return sectionTitles[section]
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
        let title = sectionTitles[indexPath.section]
        if let itemsInSection = groupedItems[title] {
            cell.textLabel?.text = itemsInSection[indexPath.row]
        }
        return cell
    }
    func sectionIndexTitles(for tableView: UITableView) -> [String]?{
        return sectionTitles 
    }
    
    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        if searchText.isEmpty {
            groupData(items: items)
        }else {
            let filtered = items.filter { $0.lowercased().contains(searchText.lowercased()) }
            groupData(items: filtered)
        }
    }
}
