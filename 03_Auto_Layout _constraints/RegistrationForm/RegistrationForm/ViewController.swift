//
//  ViewController.swift
//  RegistrationForm
//
//  Created by vijay on 19/01/26.
//

import UIKit

class ViewController: UIViewController, UITextFieldDelegate{
    
    var iconClick = false
    var ImageIcon = UIImageView()
    
    let passwordIcon = UIImageView(image: UIImage(named: "closeeyes"))
    let confirmPasswordIcon = UIImageView(image: UIImage(named: "closeeyes"))
    
    
        // TextFeild defined
    @IBOutlet weak var txtName: UITextField!
    @IBOutlet weak var txtEmail: UITextField!
    @IBOutlet weak var txtMobileNumber: UITextField!
    @IBOutlet weak var txtPassword: UITextField!
    @IBOutlet weak var txtConformPassword: UITextField!
    
    // Error defined
    @IBOutlet weak var lblNameError: UILabel!
    @IBOutlet weak var lblEmailError: UILabel!
    @IBOutlet weak var lblMobileNumberError: UILabel!
    
    @IBOutlet weak var lblPasswordError: UILabel!
    @IBOutlet weak var lblConformPasswordError: UILabel!
    
    
    func hideAllErrors() {
        lblNameError.isHidden = true
        lblEmailError.isHidden = true
        lblMobileNumberError.isHidden = true
        lblPasswordError.isHidden = true
        lblConformPasswordError.isHidden = true
    }
    
    
    @IBAction func ErrorChecking(_ sender: UIButton) {
            hideAllErrors()
            var isValid = true

            // Name
            if txtName.text?.trimmingCharacters(in: .whitespaces).isEmpty == true {
                lblNameError.text = "Please enter your name"
                lblNameError.isHidden = false
                isValid = false
            }

            // Email
            if !isValidEmail(txtEmail.text ?? "") {
                lblEmailError.text = "Please enter a valid email"
                lblEmailError.isHidden = false
                isValid = false
            }

            // Mobile Number
            if !isValidMobile(txtMobileNumber.text ?? "") {
                lblMobileNumberError.text = "Please enter a valid mobile number"
                lblMobileNumberError.isHidden = false
                isValid = false
            }

            // Password
            if (txtPassword.text ?? "").count < 6 {
                lblPasswordError.text = "Password must be at least 6 characters"
                lblPasswordError.isHidden = false
                isValid = false
            }

            // Confirm Password
            if txtPassword.text != txtConformPassword.text {
                lblConformPasswordError.text = "Passwords do not match"
                lblConformPasswordError.isHidden = false
                isValid = false
            }
        
        if isValid {
            
            let HomePage = self.storyboard?.instantiateViewController(withIdentifier: "HomePageView") as! HomePageViewController
            
            HomePage.Name = txtName.text
            HomePage.Email = txtEmail.text
            HomePage.MobileNumber = txtMobileNumber.text
            HomePage.Password = txtPassword.text
            
            self.navigationController?.pushViewController(HomePage, animated: true)
            
            let alert = UIAlertController(
                title: "Successfully Sign Up",
                message: "",
                preferredStyle: .alert
            )

            alert.addAction(UIAlertAction(title: "OK", style: .default))

            self.present(alert, animated: true)
            
        }
    }
    
    // set border with user typing
    func textFieldDidBeginEditing(_ textField: UITextField) {
        textField.layer.borderColor = UIColor.systemBlue.cgColor
        textField.layer.borderWidth = 2.0
    }
    
    //unset while user typing end
    func textFieldDidEndEditing(_ textField: UITextField) {
        textField.layer.borderColor = nil
        textField.layer.borderWidth = 0.0
    }
    
    // Email Validation
    func isValidEmail(_ email: String) -> Bool {
        let emailRegex = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}"
        return NSPredicate(format: "SELF MATCHES %@", emailRegex).evaluate(with: email)
    }

    // Mobile Number Validation
    func isValidMobile(_ mobile: String) -> Bool {
        let mobileRegex = "^[0-9]{10}$"
        return NSPredicate(format: "SELF MATCHES %@", mobileRegex).evaluate(with: mobile)
    }
    
    // Move from one textfield to another
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        let nextTag: NSInteger = textField.tag + 1

        let nextResponder: UIResponder = textField.superview!.viewWithTag(nextTag)!
        if (nextResponder != nil) {
            nextResponder.becomeFirstResponder()
        } else {
            textField.resignFirstResponder()
        }
        return false
    }
    
    
    // Show and hide password
    func setupPasswordIcons() {

        setupIcon(passwordIcon, for: txtPassword, tag: 1)
        setupIcon(confirmPasswordIcon, for: txtConformPassword, tag: 2)
    }

    func setupIcon(_ icon: UIImageView, for textField: UITextField, tag: Int) {

        icon.isUserInteractionEnabled = true
        icon.tag = tag

        let tap = UITapGestureRecognizer(target: self, action: #selector(imageTapped(_:)))
        icon.addGestureRecognizer(tap)

        let contentView = UIView(
            frame: CGRect(x: 0, y: 0, width: 30, height: 30)
        )

        icon.frame = CGRect(x: -10, y: 0, width: 25, height: 25)
        contentView.addSubview(icon)

        textField.rightView = contentView
        textField.rightViewMode = .always
    }

    @objc func imageTapped(_ sender: UITapGestureRecognizer) {

        guard let icon = sender.view as? UIImageView else { return }

        let textField: UITextField

        if icon.tag == 1 {
            textField = txtPassword
        } else {
            textField = txtConformPassword
        }

        let wasFirstResponder = textField.isFirstResponder
        let text = textField.text

        textField.isSecureTextEntry.toggle()
        textField.text = text

        if wasFirstResponder {
            textField.becomeFirstResponder()
        }

        icon.image = UIImage(
            named: textField.isSecureTextEntry ? "closeeyes" : "openeyes"
        )
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        txtName.delegate = self
        txtEmail.delegate = self
        txtMobileNumber.delegate = self
        txtPassword.delegate = self
        txtConformPassword.delegate = self
        
        txtName.returnKeyType = .next
        txtEmail.returnKeyType = .next
        txtMobileNumber.returnKeyType = .next
        txtPassword.returnKeyType = .next
        txtConformPassword.returnKeyType = .go
        
        setupPasswordIcons()
        hideAllErrors()
    }
}

