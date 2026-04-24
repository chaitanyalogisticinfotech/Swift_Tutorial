//
//  ViewController.swift
//  Change_Label_Text
//
//  Created by vijay on 15/01/26.
//

import UIKit

class ViewController: UIViewController {

    
    @IBOutlet weak var lblWelcomeIOS: UILabel!
    

    @IBAction func OnButton(_ sender: Any) {
        if lblWelcomeIOS.text == "Welcome IOS" {
            lblWelcomeIOS.text = "Welcome User"
        } else{
            lblWelcomeIOS.text = "Welcome IOS"
        }
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        
    }
}

