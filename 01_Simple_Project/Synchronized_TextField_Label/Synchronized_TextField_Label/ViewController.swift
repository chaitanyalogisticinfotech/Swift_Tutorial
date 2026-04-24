//
//  ViewController.swift
//  Synchronized_TextField_Label
//
//  Created by vijay on 15/01/26.
//

import UIKit

class ViewController: UIViewController {
    
    @IBOutlet weak var lblTextDisplay: UILabel!
    
    @IBOutlet weak var txtInput: UITextField!
    
    @IBAction func textDidChange(_ sender: Any) {
        
        guard let text = txtInput.text, !text.isEmpty else {
            
            lblTextDisplay.text = "Enter the text"
            return
            
            }
        lblTextDisplay.text = text
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }
}

