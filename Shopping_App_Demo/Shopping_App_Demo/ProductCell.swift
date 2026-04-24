//
//  ProductCell.swift
//  Shopping_App_Demo
//
//  Created by Chaitanya on 23/02/26.
//

import UIKit

class ProductCell: UICollectionViewCell {
    
    @IBOutlet weak var productImageView: UIImageView!
    @IBOutlet weak var descriptionLabel: UILabel!
    @IBOutlet weak var priceLabel: UILabel!
    
    
    override func layoutSubviews() {
        super.layoutSubviews()
        productImageView.layer.cornerRadius = 16
        productImageView.clipsToBounds = true
        
        productImageView.layer.shadowColor = UIColor.black.cgColor
        productImageView.layer.shadowOpacity = 0.25
        productImageView.layer.shadowOffset = CGSize(width: 3, height: 0)
        productImageView.layer.shadowRadius = 5
        productImageView.layer.masksToBounds = false
        
    }
}
