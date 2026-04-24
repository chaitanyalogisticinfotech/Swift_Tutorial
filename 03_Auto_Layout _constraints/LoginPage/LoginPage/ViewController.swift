//
//  ViewController.swift
//  LoginPage
//
//  Created by vijay on 16/01/26.
//

import UIKit

class ViewController: UIViewController, UITextFieldDelegate  {

    var iconClick = false
    var ImageIcon = UIImageView()
   
    
    // For Input Text
    @IBOutlet weak var txtEmail: UITextField!
    @IBOutlet weak var txtPassword: UITextField!
    @IBOutlet weak var btnLogin: UIButton!
    
    // For Error Message
    @IBOutlet weak var lblErrorMessage1: UILabel!
    @IBOutlet weak var lblErrorMessage2: UILabel!
    
    
    @IBAction func ErrorChecking(_ sender: Any) {
        
        lblErrorMessage1.text = ""
        lblErrorMessage2.text = ""
        
        guard let email = txtEmail.text, !email.isEmpty else{
            lblErrorMessage1.text = "*Plese Enter the Text"
            return
        }
        guard let Password = txtPassword.text, !Password.isEmpty else{
            lblErrorMessage2.text = "*Plese Enter the Password"
            return
        }
        
        if email != "abc@gmail.com"{
            lblErrorMessage1.text = "*Email is invalid"
        }
        if Password != "12345"{
            lblErrorMessage2.text = "*Password is invalid"
        }
        if email == "abc@gmail.com" && Password == "12345"{
            let alert = UIAlertController(
                title: "Successfully Login",
                message: "",
                preferredStyle: .alert
            )

            alert.addAction(UIAlertAction(title: "OK", style: .default))

            self.present(alert, animated: true)
        }
    }
    
    @IBAction func textFieldDidChange(_ sender: UITextField) {
        if sender == txtEmail {
            lblErrorMessage1.text = ""
        } else if sender == txtPassword {
            lblErrorMessage2.text = ""
        }
    }
    
    func textFieldDidBeginEditing(_ textField: UITextField) {
        textField.layer.borderColor = UIColor.green.cgColor
        textField.layer.borderWidth = 2.0
    }
    
    func textFieldDidEndEditing(_ textField: UITextField) {
        textField.layer.borderColor = nil
        textField.layer.borderWidth = 0.0
    }
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        if(textField.returnKeyType == .next){
            txtEmail.resignFirstResponder()
            txtPassword.becomeFirstResponder()
        }else{
            txtPassword.resignFirstResponder()
            ErrorChecking(Any.self)
        }
        return true
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        txtEmail.delegate = self
        txtPassword.delegate = self
        
        
        txtEmail.returnKeyType = .next
        txtPassword.returnKeyType = .go
        
        ImageIcon.image = UIImage(named:"closeeyes")
        
        let contentView = UIView()
        contentView.addSubview(ImageIcon)
        
        contentView.frame = CGRect(x: 0, y: 0, width: UIImage(named: "closeeyes")!.size.width, height: UIImage(named: "closeeyes")!.size.height)
        
        ImageIcon.frame = CGRect(x: -10, y: 0, width: UIImage(named: "closeeyes")!.size.width, height: UIImage(named: "closeeyes")!.size.height)
        
        txtPassword.rightView = contentView
        txtPassword.rightViewMode = .always
        
        let tapGestureRecognizer = UITapGestureRecognizer(target: self, action: #selector(imageTapped(tapGestureRecognizer:)))
        ImageIcon.isUserInteractionEnabled = true
        ImageIcon.addGestureRecognizer(tapGestureRecognizer)
    }
    
    
    
    @objc func imageTapped(tapGestureRecognizer: UITapGestureRecognizer){
        iconClick.toggle()

        let text = txtPassword.text
        let wasFirstResponder = txtPassword.isFirstResponder
        txtPassword.isSecureTextEntry.toggle()

        txtPassword.text = text

        if wasFirstResponder {
            txtPassword.becomeFirstResponder()
        }

        ImageIcon.image = UIImage(
            named: iconClick ? "openeyes" : "closeeyes"
        )
        
    }

}

