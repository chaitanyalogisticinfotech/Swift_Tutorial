//
//  ImagesViewController.swift
//  Horizontal_Vertical_Scrolling
//
//  Created by vijay on 03/02/26.
//

import UIKit

class ImagesViewController: UIViewController, UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {

    @IBOutlet weak var myCollectionView: UICollectionView!
    
    var images: [String] = []
    
    // Define your spacing constants here for easy adjustment
    let columnCount: CGFloat = 3
    let lineSpacing: CGFloat = 5
    let interItemSpacing: CGFloat = 5
    let sectionInset = UIEdgeInsets(top: 10, left: 10, bottom: 10, right: 10)
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
            
            // 1. Calculate total horizontal padding
            // (Left Inset + Right Inset) + (Spacing between items * number of gaps)
        let totalHorizontalPadding = sectionInset.left + sectionInset.right + (interItemSpacing * (columnCount - 1))
            
            // 2. Subtract padding from total width and divide by column count
        let availableWidth = collectionView.frame.width - totalHorizontalPadding
        let itemWidth = floor(availableWidth / columnCount) // floor prevents sub-pixel rendering issues
            
        return CGSize(width: itemWidth, height: itemWidth)
    }
    
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
        return sectionInset
    }

    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumInteritemSpacingForSectionAt section: Int) -> CGFloat {
        return interItemSpacing
    }

    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        return lineSpacing
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return images.count
    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "ImagesCell", for: indexPath) as! ImagesCell
        cell.imgGallery.image = UIImage(named: images[indexPath.row])
            // Optional: Ensure the image fills the cell properly
        cell.imgGallery.contentMode = .scaleAspectFill
        cell.clipsToBounds = true
        return cell
    }
        
    override func viewDidLoad() {
        super.viewDidLoad()
        myCollectionView.delegate = self
        myCollectionView.dataSource = self
    }
        
}

