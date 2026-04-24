//
//  ImageCollectionCell.swift
//  Vertical_Horizonatal_Scrolling
//
//  Created by vijay on 02/02/26.
//

import UIKit

class ImageCollectionCell: UICollectionViewCell {
    @IBOutlet weak var imageView: UIImageView!

    func configure(imageName: String) {
        imageView.image = UIImage(named: imageName)
    }
}
