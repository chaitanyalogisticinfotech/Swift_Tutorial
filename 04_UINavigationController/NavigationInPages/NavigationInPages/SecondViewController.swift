//
//  SecondViewController.swift
//  NavigationInPages
//
//  Created by vijay on 20/01/26.
//

import UIKit

class SecondViewController: UIViewController {

    // SecondViewController
    
    @IBAction func NextPage(_ sender: UIButton) {
        let ThridPage = self.storyboard?.instantiateViewController(withIdentifier: "ThirdViewController")as! ThirdViewController
        
        self.navigationController?.pushViewController(ThridPage, animated: true)
    }
    
    
    @IBAction func pvrPage(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()

    
    }
    

}
