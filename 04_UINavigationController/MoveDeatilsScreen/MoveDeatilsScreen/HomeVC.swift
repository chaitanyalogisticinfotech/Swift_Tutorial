//
//  HomeVC.swift
//  MoveDeatilsScreen
//
//  Created by vijay on 21/01/26.
//

import UIKit

class HomeVC: UIViewController {

    
    @IBOutlet weak var txtName: UITextField!
    
    @IBOutlet weak var txtEmail: UITextField!
    
    @IBAction func ShowResult(_ sender: UIButton) {
        let showDetails = self.storyboard?.instantiateViewController(withIdentifier: "DetailSB") as! DetailVC
        
        showDetails.name = txtName.text!
        showDetails.email = txtEmail.text!

        self.navigationController?.pushViewController(showDetails, animated: true)
        
    }
    override func viewDidLoad() {
        super.viewDidLoad()


    }

}
