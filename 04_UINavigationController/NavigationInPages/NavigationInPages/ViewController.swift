//
//  ViewController.swift
//  NavigationInPages
//
//  Created by vijay on 20/01/26.
//

import UIKit

class ViewController: UIViewController {

    @IBAction func NextPage(_ sender: UIButton) {
        let SecondPage = self.storyboard?.instantiateViewController(withIdentifier: "SecondViewController") as! SecondViewController
        
        self.navigationController?.pushViewController(SecondPage, animated: true)
        
    }
    
    @IBAction func thridPage(_ sender: UIButton) {
        let ThirdPage = self.storyboard?.instantiateViewController(withIdentifier: "ThirdViewController") as! ThirdViewController
        
        self.navigationController?.pushViewController(ThirdPage, animated: true)
        
    }
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }


}

