//
//  MostPopularCell.swift
//  Shopping_App_Demo
//
//  Created by Chaitanya on 23/02/26.
//

import UIKit

class MostPopularCell: UICollectionViewCell {
    
    @IBOutlet weak var productImageView: UIImageView!
    @IBOutlet weak var priceLabel: UILabel!
    @IBOutlet weak var tagLabel: UILabel!
    
    override func layoutSubviews() {
        super.layoutSubviews()

        backgroundColor = .clear
      
        layer.shadowColor = UIColor.black.cgColor
        layer.shadowOpacity = 0.25
        layer.shadowOffset = CGSize(width: 3, height: 2)
        layer.shadowRadius = 6
        layer.masksToBounds = false
        
        contentView.backgroundColor = .white
        contentView.layer.cornerRadius = 12
        contentView.layer.masksToBounds = true
        
        layer.shadowPath = UIBezierPath(
            roundedRect: bounds,
            cornerRadius: 12
        ).cgPath
        
    }
}
