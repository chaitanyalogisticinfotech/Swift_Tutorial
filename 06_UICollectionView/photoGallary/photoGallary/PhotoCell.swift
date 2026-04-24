//
//  PhotoCell.swift
//  photoGallary
//
//  Created by vijay on 26/01/26.
//

import UIKit

class PhotoCell: UICollectionViewCell {
    
    @IBOutlet weak var imgCell: UIImageView!
    
    @IBOutlet weak var lblCell: UILabel!
    
    override func prepareForReuse() {
            super.prepareForReuse()

            imgCell.image = nil
            lblCell.text = nil

            contentView.backgroundColor = .clear
            contentView.layer.cornerRadius = 0
        }
    
}
