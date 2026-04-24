//
//  ViewController.swift
//  photoGallary
//
//  Created by vijay on 26/01/26.
//

import UIKit

class ViewController: UIViewController, UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {

    @IBOutlet weak var CollectionView: UICollectionView!
    
    var imagesArray: [String] = ["1", "2", "3", "3","2","1","1", "2", "3", "3","2","1","1", "2", "3", "3","2","1"]
    
    var ArrLbl : [String] = ["aqwdwed","wedw","sdsgdsgrd", "aqwdwed","wedw","sdsgdsgrd", "aqwdwed","wedw","sdsgdsgrd", "aqwdwed","wedw","sdsgdsgrd", "aqwdwed","wedw","sdsgdsgrd", "aqwdwed","wedw","sdsgdsgrd"]

    private let spacing: CGFloat = 16

    
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return imagesArray.count
    }
        
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "cell", for: indexPath) as! PhotoCell
            
        cell.imgCell.image = UIImage(named: imagesArray[indexPath.item])
        cell.lblCell.text = ArrLbl[indexPath.item]
        cell.imgCell.contentMode = .scaleAspectFill
        cell.contentView.layer.cornerRadius = 10
        cell.contentView.layer.masksToBounds = true
        cell.contentView.backgroundColor = .lightGray
            
        return cell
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
        print("collectionView.bounds.width: ",collectionView.bounds.width)
        print("collectionView.bounds.height: ",collectionView.bounds.height)
        
        let availableWidth = collectionView.bounds.width - totalSpacing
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
        CollectionView.collectionViewLayout = layout
        CollectionView.delegate = self
        CollectionView.dataSource = self
        
    }
    
    override func viewWillTransition(
        to size: CGSize,
        with coordinator: UIViewControllerTransitionCoordinator
    ) {
        super.viewWillTransition(to: size, with: coordinator)

        coordinator.animate(alongsideTransition: { _ in
            self.CollectionView.collectionViewLayout.invalidateLayout()
        })
    }
}
