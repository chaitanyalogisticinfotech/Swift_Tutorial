//
//  ViewController.swift
//  buttonClickBackGroundChange
//
//  Created by vijay on 23/01/26.
//

import UIKit

class ViewController: UIViewController {

    
    @IBOutlet weak var lblMode: UILabel!
    @IBOutlet weak var swtMode: UISwitch!
    
    var isDark = false
    
    
    func updateBackground(isDark: Bool){
        view.backgroundColor = isDark ? .black : .white
        lblMode.text = isDark ? "Dark Mode" : "Light Mode"
        lblMode.textColor = isDark ? .white: .black
        
    }
    
    @IBAction func ChangeColor(_ sender: UISwitch) {
        updateBackground(isDark: sender.isOn)
        
    }
    
    @IBAction func SaveSetting(_ sender: UIButton) {
        UserDefaults.standard.set(swtMode.isOn, forKey: "toggleKey")
        let alert = UIAlertController(
            title: "Save Successfully",
            message: "",
            preferredStyle: .alert
        )
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        self.present(alert, animated: true)
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        let isDarkMode = UserDefaults.standard.bool(forKey:"toggleKey")
        swtMode.isOn = isDarkMode
        updateBackground(isDark: isDarkMode)
    }
}

