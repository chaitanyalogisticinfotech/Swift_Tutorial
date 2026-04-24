//
//  FourthPage.swift
//  MultiPageNavigation
//
//  Created by vijay on 21/01/26.
//

import UIKit

class FourthPage: UIViewController {

    @IBAction func MovePVRPage(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }
    
    
    @IBAction func MoveHomePage(_ sender: UIButton) {
        self.navigationController?.popToRootViewController(animated: true)
        
    }
    override func viewDidLoad() {
        super.viewDidLoad()

        
    }
    


}
