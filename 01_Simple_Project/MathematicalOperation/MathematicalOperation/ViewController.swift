//
//  ViewController.swift
//  MathematicalOperation
//
//  Created by vijay on 15/01/26.
//

import UIKit

class ViewController: UIViewController {

    
    @IBOutlet weak var txtInput1: UITextField!
    @IBOutlet weak var txtInput2: UITextField!
    

    @IBOutlet weak var AdditionResult: UILabel!
    @IBOutlet weak var SubtractionResult: UILabel!
    @IBOutlet weak var MultiplicationResult: UILabel!
    @IBOutlet weak var DivisionResult: UILabel!
    
    
    @IBOutlet weak var lblError1: UILabel!
    @IBOutlet weak var lblError2: UILabel!
    

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        clearErrors()
    }
    
    
    func clearErrors(){
        lblError1.text = ""
        lblError1.text = ""
    }
    
   
    @IBAction func ErrorDetection(_ sender: Any) {
        clearErrors()
        
        guard let text1 = txtInput1.text, !text1.isEmpty else {
            lblError1.text = "*Please enter a number"
            return
        }

        guard let number1 = Double(text1) else {
            lblError1.text = "*Invalid number"
            return
        }

        guard let text2 = txtInput2.text, !text2.isEmpty else {
            lblError2.text = "*Please enter a number"
            return
        }

        guard let number2 = Double(text2) else {
            lblError2.text = "*Invalid number"
            return
        }

        if number2 == 0 {
            lblError2.text = "*Cannot divide by zero"
            return
        }

        Calculate(number1, number2)
        
    }
    
    func Calculate(_ NumberInput1:Double, _ NumberInput2: Double) {

        AdditionResult.text = "Addition: \(NumberInput1 + NumberInput2)"
        SubtractionResult.text = "Subtraction: \(NumberInput1 - NumberInput2)"
        MultiplicationResult.text = "Multiplication: \(NumberInput1 * NumberInput2)"
        DivisionResult.text = "Division: \(NumberInput1 / NumberInput2)"
        
        clearErrors()
    }
    



}

