//
//  ViewController.swift
//  TableView
//
//  Created by vijay on 21/01/26.
//

import UIKit

class ViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {
    
    var FruitName = ["Apple","Banana","Orange","Cherry","Mangoo"]
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return FruitName.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let FruitCell = tableView.dequeueReusableCell(withIdentifier: "FruitCell")
        FruitCell?.textLabel?.text = FruitName[indexPath.row]
        return FruitCell!
    }
    

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }
    
    
    

}

