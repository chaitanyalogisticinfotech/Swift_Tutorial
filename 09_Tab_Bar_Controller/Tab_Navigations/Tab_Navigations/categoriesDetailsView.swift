//
//  categoriesDetailsView.swift
//  Tab_Navigations
//
//  Created by vijay on 05/02/26.
//

import UIKit

class categoriesDetailsView: UIViewController {

    @IBOutlet weak var lblCategoriesDetailTitle: UILabel!
    var selectedCategory: String!
   
    override func viewDidLoad() {
        super.viewDidLoad()
        lblCategoriesDetailTitle.text = selectedCategory
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        let isDark = UserDefaults.standard.bool(forKey: "isDarkMode")
        view.backgroundColor = isDark ? .black : .white
        lblCategoriesDetailTitle.textColor = isDark ? .white : .black
    }
}
