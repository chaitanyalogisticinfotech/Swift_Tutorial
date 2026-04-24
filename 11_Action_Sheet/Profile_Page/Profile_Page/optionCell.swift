//
//  optionCell.swift
//  Profile_Page
//
//  Created by Chaitanya on 13/02/26.
//

import UIKit

protocol OptionCellDelegate: AnyObject {
    func didTapOption(title: String)
}

class optionCell: UICollectionViewCell {
    
    
    @IBOutlet weak var btnOptions: UIButton!
    
    weak var delegate: OptionCellDelegate?
       var optionTitle: String?
       
       @IBAction func btnTapped(_ sender: UIButton) {
           if let title = optionTitle {
               delegate?.didTapOption(title: title)
           }
       }
}
