//
//  TableViewCell.swift
//  ShoppingList
//
//  Created by vijay on 22/01/26.
//

import UIKit

class TableViewCell: UITableViewCell {

    @IBOutlet weak var txtInputItems: UITextField!
   
    @IBAction func addItems(_ sender: UIButton) {
        
    }
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
