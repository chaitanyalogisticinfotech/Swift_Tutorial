//
//  RecentlyCell.swift
//  Shopping_App_Demo
//
//  Created by Chaitanya on 19/02/26.
//

import UIKit

class RecentlyCell: UICollectionViewCell {

    @IBOutlet weak var imgView: UIImageView!
    
    override func layoutSubviews() {
        super.layoutSubviews()
        
        imgView.layer.cornerRadius = imgView.frame.height / 2
        imgView.clipsToBounds = true
        imgView.contentMode = .scaleAspectFill
        
        layer.shadowColor = UIColor.black.cgColor
        layer.shadowOpacity = 0.25
        layer.shadowOffset = CGSize(width: 0, height: 0)
        layer.shadowRadius = 4
        layer.masksToBounds = false
        
    }
    
}
