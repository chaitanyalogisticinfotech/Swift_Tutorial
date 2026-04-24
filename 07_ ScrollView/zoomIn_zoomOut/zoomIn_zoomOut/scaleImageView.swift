//
//  scaleImageView.swift
//  zoomIn_zoomOut
//
//  Created by vijay on 04/02/26.
//

import UIKit

class scaleImageView: UIViewController, UIScrollViewDelegate {
    
    @IBOutlet weak var scrView: UIScrollView!
    @IBOutlet weak var imgZoomInZoomOut: UIImageView!
    
    
    var imagesFromGallery: UIImage?

    override func viewDidLoad() {
        super.viewDidLoad()
        imgZoomInZoomOut.image = imagesFromGallery
    }

    func viewForZooming(in scrollView: UIScrollView) -> UIView? {
        return imgZoomInZoomOut
    }
}
