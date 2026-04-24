//
//  ImageCell.swift
//  multipleSections
//
//  Created by vijay on 28/01/26.
//

import UIKit

class ImageCell: UICollectionViewCell {
    @IBOutlet weak var imageView: UIImageView!

        override var isSelected: Bool {
            didSet {
                contentView.backgroundColor = isSelected ? .systemBlue : .clear
            }
        }

        override func prepareForReuse() {
            super.prepareForReuse()
            contentView.backgroundColor = .clear
        }

       override func awakeFromNib() {
           super.awakeFromNib()
//           imageView.contentMode = .scaleAspectFill
           imageView.clipsToBounds = true

           contentView.layer.cornerRadius = 10
           contentView.layer.masksToBounds = true
       }

       override var isHighlighted: Bool {
           didSet {
               contentView.alpha = isHighlighted ? 0.6 : 1.0
           }
       }
}
