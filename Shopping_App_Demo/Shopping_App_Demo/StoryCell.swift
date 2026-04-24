//
//  StoryCell.swift
//  Shopping_App_Demo
//
//  Created by Chaitanya on 20/02/26.
//

import UIKit

class StoryCell: UICollectionViewCell {
    
    @IBOutlet weak var storyImageView: UIImageView!
    
    override func layoutSubviews() {
        super.layoutSubviews()
        
        contentView.layer.cornerRadius = 16
        contentView.clipsToBounds = true
    }
}
