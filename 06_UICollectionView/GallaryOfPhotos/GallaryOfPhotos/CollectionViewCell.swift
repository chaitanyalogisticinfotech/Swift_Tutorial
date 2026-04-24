//
//  CollectionViewCell.swift
//  GallaryOfPhotos
//
//  Created by vijay on 26/01/26.
//

import UIKit

class CollectionViewCell: UICollectionViewCell {
    
    @IBOutlet weak var imgDisplay: UIImageView!
    
    override func awakeFromNib() {
            super.awakeFromNib()
            imgDisplay.contentMode = .scaleAspectFill
            imgDisplay.clipsToBounds = true
        }
    
}
