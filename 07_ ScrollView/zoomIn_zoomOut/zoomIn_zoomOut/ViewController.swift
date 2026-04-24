//
//  ViewController.swift
//  zoomIn_zoomOut
//
//  Created by vijay on 04/02/26.
//

import UIKit

class ViewController: UIViewController, UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {

    @IBOutlet weak var ImagesCollection: UICollectionView!
    
    var images: [String] = ["meow","1","2","3","4","5","6","7","8","9","10","11","12","13","2","5","6","1","9","8","3"]
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return images.count
    }
        
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = ImagesCollection.dequeueReusableCell(withReuseIdentifier: "imagesCollectionCell", for: indexPath) as! imagesCollectionCell
            
        cell.imgGallaryPhotos.image = UIImage(named: images[indexPath.item])
//        cell.imgGallaryPhotos.text = images[indexPath.item]
        cell.imgGallaryPhotos.contentMode = .scaleAspectFill
        cell.contentView.layer.cornerRadius = 10
        cell.contentView.layer.masksToBounds = true
        cell.contentView.backgroundColor = .lightGray
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let showDetails = storyboard?.instantiateViewController(withIdentifier: "scaleImageView") as! scaleImageView
        showDetails.imagesFromGallery = UIImage(named: images[indexPath.item])
        navigationController?.pushViewController(showDetails, animated: true)
    }

    
    func itemsPerRow() -> CGFloat {
        let isLandscape = view.bounds.width > view.bounds.height
        print("view.bounds.width: ",view.bounds.width)
        print("view.bounds.height: ",view.bounds.height)
        return isLandscape ? 5 : 3
    }
    
    func collectionView( _ collectionView: UICollectionView,
        layout collectionViewLayout: UICollectionViewLayout,
        sizeForItemAt indexPath: IndexPath
    ) -> CGSize {

        let itemsPerRow = itemsPerRow()
        let totalSpacing: CGFloat = 16 * (itemsPerRow + 1)
        
        let availableWidth = ImagesCollection.bounds.width - totalSpacing
        let side = floor(availableWidth / itemsPerRow)

        return CGSize(width: side, height: side)
    }

    func collectionView(
        _ collectionView: UICollectionView,
        layout collectionViewLayout: UICollectionViewLayout,
        minimumInteritemSpacingForSectionAt section: Int
    ) -> CGFloat {
        return 16
    }

    func collectionView(
        _ collectionView: UICollectionView,
        layout collectionViewLayout: UICollectionViewLayout,
        minimumLineSpacingForSectionAt section: Int
    ) -> CGFloat {
        return 16
    }

    func collectionView(
        _ collectionView: UICollectionView,
        layout collectionViewLayout: UICollectionViewLayout,
        insetForSectionAt section: Int
    ) -> UIEdgeInsets {
        return UIEdgeInsets(top: 16, left: 16, bottom: 16, right: 16)
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        let layout = UICollectionViewFlowLayout()
        ImagesCollection.collectionViewLayout = layout
        ImagesCollection.delegate = self
        ImagesCollection.dataSource = self
    }
    
    override func viewWillTransition(
        to size: CGSize,
        with coordinator: UIViewControllerTransitionCoordinator
    ) {
        super.viewWillTransition(to: size, with: coordinator)

        coordinator.animate(alongsideTransition: { _ in
            self.ImagesCollection.collectionViewLayout.invalidateLayout()
        })
    }

}
