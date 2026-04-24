//
//  CategoryCell.swift
//  Shopping_App_Demo
//
//  Created by Chaitanya on 23/02/26.
//

import UIKit

class CategoryCell: UICollectionViewCell {
    @IBOutlet weak var image1: UIImageView!
        @IBOutlet weak var image2: UIImageView!
        @IBOutlet weak var image3: UIImageView!
        @IBOutlet weak var image4: UIImageView!
        
        @IBOutlet weak var titleLabel: UILabel!
        @IBOutlet weak var countLabel: UILabel!
        
        // Adding a container view outlet to handle the rounded corners/background
        @IBOutlet weak var containerView: UIView!
        @IBOutlet weak var badgeView: UIView!
        override func awakeFromNib() {
            super.awakeFromNib()
            setupUI()
        }

    private func setupUI() {
        
        containerView.backgroundColor = .white
        containerView.layer.cornerRadius = 15
        
        containerView.layer.shadowColor = UIColor.black.cgColor
        containerView.layer.shadowOpacity = 0.20
        containerView.layer.shadowOffset = CGSize(width: 0, height: 6)
        containerView.layer.shadowRadius = 12
        
     
        containerView.layer.borderWidth = 0.5
        containerView.layer.borderColor = UIColor.lightGray.withAlphaComponent(0.3).cgColor
        
        containerView.layer.masksToBounds = false
        
        let images = [image1, image2, image3, image4]
        images.forEach { img in
            img?.contentMode = .scaleAspectFill
            img?.layer.cornerRadius = 8
            img?.clipsToBounds = true
        }
        
        badgeView.backgroundColor = UIColor(white: 0.95, alpha: 1.0)
        badgeView.layer.cornerRadius = 10
        badgeView.clipsToBounds = true
    }
    func configure(with category: ProductCategory) {
            titleLabel.text = category.title
            countLabel.text = category.count
            
            if category.images.count >= 4 {
                image1.image = UIImage(named: category.images[0])
                image2.image = UIImage(named: category.images[1])
                image3.image = UIImage(named: category.images[2])
                image4.image = UIImage(named: category.images[3])
            }
    }
}
