//
//  categoriesView.swift
//  Tab_Navigations
//
//  Created by vijay on 05/02/26.
//

import UIKit



class categoriesView: UIViewController, UITableViewDataSource, UITableViewDelegate {

    @IBOutlet weak var tblcategories: UITableView!
    var categoriesList :[String] = ["Books","Music","Movies"]
    
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return categoriesList.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tblcategories.dequeueReusableCell(withIdentifier: "categoriesTableCell", for: indexPath) as! categoriesTableCell
        
        cell.lblCategoriestext.text = categoriesList[indexPath.row]
        
        let isDark = UserDefaults.standard.bool(forKey: "isDarkMode")

        cell.lblCategoriestext.text = categoriesList[indexPath.row]
        cell.lblCategoriestext.textColor = isDark ? .white : .black

        
        cell.backgroundColor = isDark ? .black : .white
        cell.contentView.backgroundColor = isDark ? .black : .white
    
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        print("Selcted \(indexPath.row)")
        
        let categoriesDetailsView = self.storyboard?.instantiateViewController(withIdentifier: "categoriesDetailsView") as! categoriesDetailsView
        
        categoriesDetailsView.selectedCategory = categoriesList[indexPath.row]
        
        self.navigationController?.pushViewController(categoriesDetailsView, animated: true)
        
        
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        tblcategories.dataSource = self
        tblcategories.delegate = self
        
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)

        let isDark = UserDefaults.standard.bool(forKey: "isDarkMode")
        view.backgroundColor = isDark ? .black : .white
        tblcategories.backgroundColor = isDark ? .black : .white

        tblcategories.reloadData()
    }

}
