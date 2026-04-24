//
//  TopProductsCell.swift
//  Shopping_App_Demo
//
//  Created by Chaitanya on 24/02/26.
//

import UIKit

class TopProductsCell: UICollectionViewCell {
    @IBOutlet weak var borderView: UIView!
    @IBOutlet weak var imgView2: UIImageView!

    override func layoutSubviews() {
        super.layoutSubviews()

        
        borderView.layer.cornerRadius = borderView.frame.height / 2
        borderView.backgroundColor = .white
        borderView.clipsToBounds = false

        
        imgView2.layer.cornerRadius = imgView2.frame.height / 2
        imgView2.clipsToBounds = true
        imgView2.contentMode = .scaleAspectFill

        
        layer.shadowColor = UIColor.black.cgColor
        layer.shadowOpacity = 0.15
        layer.shadowOffset = CGSize(width: 0, height: 4)
        layer.shadowRadius = 6
        layer.masksToBounds = false

        layer.shadowPath = UIBezierPath(
            ovalIn: borderView.frame
        ).cgPath
    }

}
