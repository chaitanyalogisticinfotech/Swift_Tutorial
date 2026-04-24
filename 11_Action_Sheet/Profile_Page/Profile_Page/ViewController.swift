//
//  ViewController.swift
//  Profile_Page
//
//  Created by Chaitanya on 13/02/26.
//

import UIKit

class ViewController: UIViewController {

    
    @IBOutlet weak var imgProfile: UIImageView!
    @IBOutlet weak var imgAvtar: UIImageView!
    
    private var selectedImage: UIImage?
    
    @IBAction func openBottomSheet(_ sender: UIButton) {
        guard let bottomSheetVC = storyboard?.instantiateViewController(
             withIdentifier: "BottomSheet"
         ) as? BottomSheet else {
             return
         }
         
         bottomSheetVC.modalPresentationStyle = .pageSheet
         
         if let sheet = bottomSheetVC.sheetPresentationController {
             sheet.detents = [
                 .custom { _ in
                     return 330 // adjust height if needed
                 }
             ]
             sheet.prefersGrabberVisible = true
             sheet.prefersScrollingExpandsWhenScrolledToEdge = false
         }
         
         bottomSheetVC.onImageUploaded = { [weak self] image in
             self?.imgProfile.image = image
         }

         present(bottomSheetVC, animated: true)
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        
        imgProfile.layer.cornerRadius = imgProfile.frame.height / 2
        imgProfile.clipsToBounds = true
        
        imgAvtar.layer.cornerRadius = imgAvtar.frame.height / 2
        imgAvtar.clipsToBounds = true
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
    }


}

