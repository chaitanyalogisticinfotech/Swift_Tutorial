//
//  ViewController.swift
//  Button_Keyborad_Disable
//
//  Created by vijay on 16/01/26.
//

import UIKit

class ViewController: UIViewController {

    
    @IBOutlet weak var lblDisplayText: UILabel!
    
    @IBOutlet weak var txtInputText: UITextField!
    
    @IBOutlet weak var btnDisplay: UIButton!
    
    @IBOutlet weak var lblErrorMessage: UILabel!
    
    
    @IBAction func InputingText(_ sender: UITextField) {
        btnDisplay.isEnabled = true
        guard let text = txtInputText.text, !text.isEmpty else {
            btnDisplay.isEnabled = false
            return
        }
    }
    
    @IBAction func ChangeText(_ sender: UIButton) {
        lblDisplayText.text = txtInputText.text
    }

    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        btnDisplay.isEnabled = false
        initializeHideKeyboard()
    }


}

extension ViewController {
    
    func initializeHideKeyboard(){
        //Declare a Tap Gesture Recognizer which will trigger our dismissMyKeyboard() function
        let tap: UITapGestureRecognizer = UITapGestureRecognizer(
            target: self,
            action: #selector(dismissMyKeyboard))
        
        //Add this tap gesture recognizer to the parent view
        view.addGestureRecognizer(tap)
    }
    
    @objc func dismissMyKeyboard(){
        //endEditing causes the view (or one of its embedded text fields) to resign the first responder status.
        //In short- Dismiss the active keyboard.
        view.endEditing(true)
    }
    
}
