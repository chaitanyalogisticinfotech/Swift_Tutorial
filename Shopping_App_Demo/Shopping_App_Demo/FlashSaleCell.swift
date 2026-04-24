//
//  FlashSaleCell.swift
//  Shopping_App_Demo
//
//  Created by Chaitanya on 24/02/26.
//

import UIKit

class FlashSaleCell: UICollectionViewCell {
     @IBOutlet weak var cardView: UIView!
     @IBOutlet weak var productImageView: UIImageView!
     @IBOutlet weak var discountLabel: UILabel!
     
     override func awakeFromNib() {
         super.awakeFromNib()
         
         setupUI()
     }
     
     private func setupUI() {
         cardView.layer.cornerRadius = 16
         cardView.backgroundColor = .white
         cardView.clipsToBounds = true
         
         productImageView.layer.cornerRadius = 12
         productImageView.clipsToBounds = true
         productImageView.contentMode = .scaleAspectFill

         discountLabel.backgroundColor = .systemRed
         discountLabel.textColor = .white
         discountLabel.font = .boldSystemFont(ofSize: 11)
         discountLabel.layer.cornerRadius = 6
         discountLabel.clipsToBounds = true
         discountLabel.textAlignment = .center
     }
     
     override func layoutSubviews() {
         super.layoutSubviews()
         
         layer.shadowColor = UIColor.black.cgColor
         layer.shadowOpacity = 0.08
         layer.shadowOffset = CGSize(width: 0, height: 4)
         layer.shadowRadius = 6
         layer.masksToBounds = false
     }
}
