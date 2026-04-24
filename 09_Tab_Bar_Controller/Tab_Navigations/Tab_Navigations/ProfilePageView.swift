//
//  ProfilePageView.swift
//  Tab_Navigations
//
//  Created by vijay on 05/02/26.
//

import UIKit

class ProfilePageView: UIViewController {

    @IBOutlet weak var lblCurrentMode: UILabel!
    
    @IBOutlet weak var swtMode: UISwitch!
    
    let themeKey = "isDarkMode"

    @IBAction func SwitchMode(_ sender: UISwitch) {
        let isDark = sender.isOn
        
        // Save to UserDefaults
        UserDefaults.standard.set(isDark, forKey: "isDarkMode")
        
        applyTheme(isDark: isDark)
    }
    
    func applyTheme(isDark: Bool) {
        if isDark {
            view.backgroundColor = .black
            lblCurrentMode.text = "Dark Mode"
            lblCurrentMode.textColor = .white
        } else {
            view.backgroundColor = .white
            lblCurrentMode.text = "Light Mode"
            lblCurrentMode.textColor = .black
        }
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        let isDark = UserDefaults.standard.bool(forKey: "isDarkMode")
        swtMode.isOn = isDark
        applyTheme(isDark: isDark)
    }
}
