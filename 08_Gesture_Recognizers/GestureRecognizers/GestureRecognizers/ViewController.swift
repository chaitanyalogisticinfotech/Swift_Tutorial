//
//  ViewController.swift
//  GestureRecognizers
//
//  Created by vijay on 04/02/26.
//

import UIKit

class ViewController: UIViewController {

    
    @IBOutlet weak var lblTextChange: UILabel!
    
    var defualtColorView = UIColor.white
    
    @IBAction func ChangeViewColor(_ sender: Any) {
        if defualtColorView == UIColor.white {
            defualtColorView = UIColor.blue
            self.view.backgroundColor = UIColor.black
            lblTextChange.textColor = UIColor.white
        }else{
            defualtColorView = UIColor.white
            self.view.backgroundColor = UIColor.white
            lblTextChange.textColor = UIColor.black
        }
        print("toch")
    }
    


    @objc func handleSwipe(_ sender: UISwipeGestureRecognizer) {
        if sender.direction == .left {
            lblTextChange.text = "Swipe Left"
        } else if sender.direction == .right {
            lblTextChange.text = "Swipe Right"
        }
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        let swipeLeft = UISwipeGestureRecognizer(target: self, action: #selector(handleSwipe(_:)))
        swipeLeft.direction = .left
        self.view.addGestureRecognizer(swipeLeft)

        let swipeRight = UISwipeGestureRecognizer(target: self, action: #selector(handleSwipe(_:)))
        swipeRight.direction = .right
        self.view.addGestureRecognizer(swipeRight)
    }


}

