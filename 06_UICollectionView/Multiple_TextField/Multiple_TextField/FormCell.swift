//
//  FormCell.swift
//  Multiple_TextField
//
//  Created by vijay on 29/01/26.
//

import UIKit

class FormCell: UICollectionViewCell {
    @IBOutlet weak var textField: UITextField!

       override func awakeFromNib() {
           super.awakeFromNib()
           textField.borderStyle = .roundedRect
       }
}
