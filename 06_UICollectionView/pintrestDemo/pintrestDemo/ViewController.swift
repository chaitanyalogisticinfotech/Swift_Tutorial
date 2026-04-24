//
//  ViewController.swift
//  pintrestDemo
//
//  Created by vijay on 04/02/26.
//

import UIKit

class ViewController: UIViewController, UICollectionViewDelegate, UICollectionViewDataSource{

    @IBOutlet weak var myCollection: UICollectionView!
    
    var photos: [String] = ["1","2","3","4","5","6","7","8","9","10","13","11","12", "5","7","6","9","meow","U1","14"]
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return photos.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = myCollection.dequeueReusableCell(withReuseIdentifier: "PinterestLayoutCell", for: indexPath) as! PinterestLayoutCell
        
        cell.imgViewer.image = UIImage(named: photos[indexPath.item])
        cell.imgViewer.contentMode = .scaleAspectFill
        cell.contentView.layer.cornerRadius = 10
        cell.contentView.layer.masksToBounds = true
        return cell
        
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        myCollection.showsVerticalScrollIndicator = false
        if let layout = myCollection.collectionViewLayout as? PinterestLayout {
          layout.delegate = self
        }

    }

}

extension ViewController: PinterestLayoutDelegate {
    func collectionView(
        _ collectionView: UICollectionView,
        heightForPhotoAtIndexPath indexPath: IndexPath
    ) -> CGFloat {

        guard let image = UIImage(named: photos[indexPath.item]) else {
            return 150
        }

        let numberOfColumns: CGFloat = 2
        let padding: CGFloat = 6 * 2
        let columnWidth = (collectionView.bounds.width / numberOfColumns) - padding

        let aspectRatio = image.size.height / image.size.width
        return columnWidth * aspectRatio
    }
}
