//
//  DetailVC.swift
//  MoveDeatilsScreen
//
//  Created by vijay on 21/01/26.
//

import UIKit

class DetailVC: UIViewController {

    var name:String! = nil
    var email:String! = nil
        
    @IBOutlet weak var lblName: UILabel!
    @IBOutlet weak var lblEmail: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        lblName.text = name
        lblEmail.text = email
        
    }
    
}
