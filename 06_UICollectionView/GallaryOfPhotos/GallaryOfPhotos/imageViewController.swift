//
//  imageViewController.swift
//  GallaryOfPhotos
//
//  Created by vijay on 26/01/26.
//

import UIKit

class imageViewController: UIViewController {

    @IBOutlet weak var imgDetailPhoto: UIImageView!
    
    
    @IBOutlet weak var lblDetailTxt: UILabel!
    
    var mainImg:UIImage?
    var mainLbl:String?
    override func viewDidLoad() {
        super.viewDidLoad()
        imgDetailPhoto.image = mainImg
        lblDetailTxt.text = mainLbl
    }
    

}
