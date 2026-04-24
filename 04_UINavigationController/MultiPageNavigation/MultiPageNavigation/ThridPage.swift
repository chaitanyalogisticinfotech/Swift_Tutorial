//
//  ThridPage.swift
//  MultiPageNavigation
//
//  Created by vijay on 21/01/26.
//

import UIKit

class ThridPage: UIViewController {

    @IBAction func MoveNextPage(_ sender: UIButton) {
        let nextPage = self.storyboard?.instantiateViewController(withIdentifier: "FourthPage") as! FourthPage
        
        self.navigationController?.pushViewController(nextPage, animated: true)
    }
    
    @IBAction func MovePVRPage(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()

    }

}
