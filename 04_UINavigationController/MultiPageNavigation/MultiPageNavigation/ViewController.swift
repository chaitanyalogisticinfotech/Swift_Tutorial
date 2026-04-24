//
//  ViewController.swift
//  MultiPageNavigation
//
//  Created by vijay on 21/01/26.
//

import UIKit

class ViewController: UIViewController {

    
    @IBAction func NextPageMove(_ sender: UIButton) {
        let nextPage = self.storyboard?.instantiateViewController(withIdentifier: "SecondPage") as! SecondPage
        
        self.navigationController?.pushViewController(nextPage, animated: true)
    }
    
    
    @IBAction func LastPageMove(_ sender: UIButton) {
        let LastPage = self.storyboard?.instantiateViewController(withIdentifier: "FourthPage") as! FourthPage
        
        self.navigationController?.pushViewController(LastPage, animated: true)
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }


}

