//
//  ExpandableHeaderView.swift
//  dropdownCategory
//
//  Created by Chaitanya on 12/02/26.
//

import UIKit

class ExpandableHeaderView: UICollectionReusableView {
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var arrowImageView: UIImageView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        arrowImageView.image = UIImage(systemName: "chevron.down")
        arrowImageView.tintColor = .gray
        layer.cornerRadius = 10
        layer.masksToBounds = true
    }


    
}
