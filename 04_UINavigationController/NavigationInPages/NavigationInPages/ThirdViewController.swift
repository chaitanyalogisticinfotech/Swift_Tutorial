//
//  ThirdViewController.swift
//  NavigationInPages
//
//  Created by vijay on 20/01/26.
//

import UIKit

class ThirdViewController: UIViewController {

    @IBAction func PreviousPage(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }
    
    
    @IBAction func MoveToRoot(_ sender: UIButton) {
        self.navigationController?.popToRootViewController(animated: true)
    }
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
    }
    

}
