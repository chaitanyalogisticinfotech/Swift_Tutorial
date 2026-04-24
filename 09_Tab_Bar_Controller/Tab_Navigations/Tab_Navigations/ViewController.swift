//
//  ViewController.swift
//  Tab_Navigations
//
//  Created by vijay on 05/02/26.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var lblWelcom: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        let isDark = UserDefaults.standard.bool(forKey: "isDarkMode")
        view.backgroundColor = isDark ? .black : .white
        lblWelcom.textColor = isDark ? .white : .black 
    }
    
}

