//
//  ViewController.swift
//  CoreData_Demo
//
//  Created by Chaitanya on 13/02/26.
//

import UIKit

class ViewController: UIViewController {

    
    @IBOutlet weak var txtName: UITextField!
    @IBOutlet weak var txtEmail: UITextField!
    @IBOutlet weak var txtMobileNumber: UITextField!
    @IBOutlet weak var txtAddress: UITextField!
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        let data = databaseHelper.ShareInstance.fetchData()
        
        for employee in data {
            print("Name:", employee.name ?? "")
            print("Email:", employee.email ?? "")
            print("Mobile:", employee.mobile_number ?? "")
            print("Address:", employee.address ?? "")
            print("----------------------")
        }
        
    }
    
    func clearField(){
        txtName.text = ""
        txtEmail.text = ""
        txtMobileNumber.text = ""
        txtAddress.text = ""
        
        return
    }
    
    @IBAction func btnRegister(_ sender: UIButton) {
        
        guard let name = txtName.text,
              let email = txtEmail.text,
              let mobile = txtMobileNumber.text,
              let address = txtAddress.text else {
            return
        }
        
        databaseHelper.ShareInstance.save(name: name,
                                           email: email,
                                           mobile: mobile,
                                           address: address)
        clearField()
    }

    
    
    @IBAction func nextScreen(_ sender: Any) {
        let nextPage = self.storyboard?.instantiateViewController(withIdentifier: "detailsScreen") as! detailsScreen
        
        // let nextPage = self.storyboard?.instantiateViewController(withIdentifier: "SecondPage") as! SecondPage
        
        self.navigationController?.pushViewController(nextPage, animated: true)
        
        
    }
    

}

