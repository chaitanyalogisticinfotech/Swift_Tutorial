//
//  HomePageViewController.swift
//  RegistrationForm
//
//  Created by vijay on 20/01/26.
//

import UIKit

class HomePageViewController: UIViewController {

    @IBOutlet weak var lblName: UILabel!
    @IBOutlet weak var lblEmail: UILabel!
    @IBOutlet weak var lblMobileNumber: UILabel!
    @IBOutlet weak var lblPassword: UILabel!
    
    
    var Name : String! = nil
    var Email : String! = nil
    var MobileNumber : String! = nil
    var Password : String! = nil
    
    override func viewDidLoad() {
        super.viewDidLoad()
        lblName.text = Name
        lblEmail.text = Email
        lblMobileNumber.text = MobileNumber
        lblPassword.text = Password
     
    }
    


}
