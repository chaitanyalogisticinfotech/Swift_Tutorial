//
//  FileCell.swift
//  progressWithFileUpload
//
//  Created by Chaitanya on 17/02/26.
//

import UIKit

class FileCell: UICollectionViewCell {
    @IBOutlet weak var imgView: UIImageView!
    @IBOutlet weak var lblName: UILabel!
    @IBOutlet weak var btnDownload: UIButton!
    @IBOutlet weak var btnCopy: UIButton!
    
    
    var downloadAction: (() -> Void)?
    var copyAction: (() -> Void)?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        imgView.contentMode = .scaleAspectFill
        imgView.clipsToBounds = true
        imgView.layer.cornerRadius = 12
    }

    override func prepareForReuse() {
        super.prepareForReuse()
        imgView.image = UIImage(systemName: "doc")
    }

    @IBAction func downloadTapped(_ sender: UIButton) {
        downloadAction?()
    }
    
    @IBAction func copyTapped(_ sender: UIButton) {
        copyAction?()
    }
}
