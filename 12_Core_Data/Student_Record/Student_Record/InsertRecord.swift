//
//  InsertRecord.swift
//  Student_Record
//
//  Created by Chaitanya on 16/02/26.
//

import UIKit

class InsertRecord: UIViewController {

    
    @IBOutlet weak var txtName: UITextField!
    @IBOutlet weak var txtEnr: UITextField!
    @IBOutlet weak var txtCGPA: UITextField!
    @IBOutlet weak var txtYear: UITextField!
    
    func clearField(){
        txtName.text = ""
        txtEnr.text = ""
        txtCGPA.text = ""
        txtYear.text = ""
        
        return
    }
    
    @IBAction func RegisterDetails(_ sender: Any) {
        guard let name = txtName.text,
              let enrno = txtEnr.text,
              let cgpa = txtCGPA.text,
              let year = txtYear.text else {
            return
        }
        
        databaseHelper.ShareInstance.save(name: name,
                                          enrno: enrno,
                                          cgpa: cgpa,
                                          year: year)
        clearField()
        if let previousVC = navigationController?.viewControllers.first(where: { $0 is ViewController }) as? ViewController {
            previousVC.fetchData()
        }
        self.navigationController?.popViewController(animated: true)
    }
    
    
    override func viewDidLoad() {
        super.viewDidLoad()

    }
    


}
