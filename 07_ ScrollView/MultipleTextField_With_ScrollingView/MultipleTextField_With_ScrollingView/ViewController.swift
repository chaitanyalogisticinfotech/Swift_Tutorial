//
//  ViewController.swift
//  MultipleTextField_With_ScrollingView
//
//  Created by vijay on 30/01/26.
//

import UIKit

class ViewController: UIViewController, UITextFieldDelegate {

    @IBOutlet weak var scrTextField: UIScrollView!
   
    
    @IBOutlet weak var contentViewHightContraint: NSLayoutConstraint!
    
    
//    // current device ni hight ne find karashe
//    let CVhight = UIScreen.main.bounds.height
//    
//    
//    // jo te default hight thi screen moti hashe to new hight assign thai jashe dynamically
//    if(CVhight > contentViewHightContraint.constant){
//        contentViewHightContraint.constant = CVhight
//    }
    
    //
    func setupTextFields() {
            let textFields = getAllTextFields(from: scrTextField)

            for (index, tf) in textFields.enumerated() {
                tf.delegate = self
                tf.tag = index + 1
                tf.returnKeyType = (index == textFields.count - 1) ? .done : .next
            }
        }

    func getAllTextFields(from view: UIView) -> [UITextField] {
            var result: [UITextField] = []

            for subview in view.subviews {
                if let tf = subview as? UITextField {
                    result.append(tf)
                }
                result.append(contentsOf: getAllTextFields(from: subview))
            }
            return result
        }
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {

            let nextTag = textField.tag + 1

            if let nextField = scrTextField.viewWithTag(nextTag) as? UITextField {
                nextField.becomeFirstResponder()
            } else {
                textField.resignFirstResponder()
                submitTapped()
            }

            return true
        }
    
    func submitTapped() {
            print("Submit pressed")
    }
    
    
    //
    func registerKeyboardNotifications() {
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(keyboardWillShow),
            name: UIResponder.keyboardWillShowNotification,
            object: nil
        )

        NotificationCenter.default.addObserver(
            self,
            selector: #selector(keyboardWillHide),
            name: UIResponder.keyboardWillHideNotification,
            object: nil
        )
    }

    deinit {
        NotificationCenter.default.removeObserver(self)
    }
    
    @objc func keyboardWillShow(_ notification: Notification) {

        guard let keyboardFrame =
            notification.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? CGRect else {
            return
        }

        let keyboardHeight = keyboardFrame.height

        scrTextField.contentInset.bottom = keyboardHeight + 20
        scrTextField.scrollIndicatorInsets.bottom = keyboardHeight + 20
    }

    @objc func keyboardWillHide(_ notification: Notification) {
        scrTextField.contentInset.bottom = 0
        scrTextField.scrollIndicatorInsets.bottom = 0
    }
    
    func textFieldDidBeginEditing(_ textField: UITextField) {
        let rect = textField.convert(textField.bounds, to: scrTextField)
        scrTextField.scrollRectToVisible(rect, animated: true)
    }
    
    
    //
    func hideKeyboardTappedAround() {
        let tap: UITapGestureRecognizer = UITapGestureRecognizer(target: self, action: #selector(ViewController.dismissKeyboard))
        tap.cancelsTouchesInView = false
        view.addGestureRecognizer(tap)
    }
    
    @objc func dismissKeyboard() {
        view.endEditing(true)
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.hideKeyboardTappedAround()
        self.setupTextFields()
        self.registerKeyboardNotifications()
    }
}
