//
//  ViewController.swift
//  LightMode_DarkMode
//
//  Created by vijay on 16/01/26.
//

import UIKit

class ViewController: UIViewController {

    var isDarkMode = false
    
    @IBOutlet weak var swtDarkMode: UISwitch!
    
    @IBAction func ChangeBackgroundColor(_ sender: UISwitch) {
        updateBackground(isDark: sender.isOn)
        UserDefaults.standard.set(sender.isOn, forKey: "toggleKey")
    }
    
    func updateBackground(isDark: Bool){
        view.backgroundColor = isDark ? .black : .white
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        let isDarkMode = UserDefaults.standard.bool(forKey:"toggleKey")
        swtDarkMode.isOn = isDarkMode
        updateBackground(isDark: isDarkMode)
    }

 
    
}

