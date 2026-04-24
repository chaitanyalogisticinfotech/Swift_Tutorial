//
//  ViewController.swift
//  GallaryOfPhotos
//
//  Created by vijay on 26/01/26.
//

import UIKit

class ViewController: UIViewController, UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {

    @IBOutlet weak var CollectionView: UICollectionView!
    
    var imagesArray: [String] = ["1", "2", "3", "3","2","1","1", "2", "3", "3","2","1","1", "2", "3", "3","2","1"]
    
    var ArrLbl : [String] = ["aqwdwed","wedw","sdsgdsgrd", "aqwdwed","wedw","sdsgdsgrd", "aqwdwed","wedw","sdsgdsgrd", "aqwdwed","wedw","sdsgdsgrd", "aqwdwed","wedw","sdsgdsgrd", "aqwdwed","wedw","sdsgdsgrd"]
    
    func collectionView(_ collectionView: UICollectionView,
                        numberOfItemsInSection section: Int) -> Int {
        return imagesArray.count
    }
        
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "cell", for: indexPath) as! CollectionViewCell
        cell.imgDisplay.image = UIImage(named: imagesArray[indexPath.item])
        return cell
    }
         
    func collectionView(_ collectionView: UICollectionView,
                        layout collectionViewLayout: UICollectionViewLayout,
                        sizeForItemAt indexPath: IndexPath) -> CGSize {

        let spacing: CGFloat = 10
        let totalSpacing = spacing * 2
        let width = (collectionView.frame.width - totalSpacing) / 3
        return CGSize(width: width, height: width)
    }

    func collectionView(_ collectionView: UICollectionView,
                        layout collectionViewLayout: UICollectionViewLayout,
                        minimumInteritemSpacingForSectionAt section: Int) -> CGFloat {
        return 5
    }

    func collectionView(_ collectionView: UICollectionView,
                        layout collectionViewLayout: UICollectionViewLayout,
                        minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        return 5
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        if let cell = collectionView.cellForItem(at: indexPath) {
            cell.contentView.backgroundColor = UIColor.lightGray
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
                cell.contentView.backgroundColor = .clear
            }
        }
        
        let imageDetail: imageViewController = self.storyboard?.instantiateViewController(identifier: "imageViewController") as! imageViewController

        imageDetail.mainLbl = ArrLbl[indexPath.row]
        imageDetail.mainImg = UIImage(named: imagesArray[indexPath.item])
        
            
        
        self.navigationController?.pushViewController(imageDetail, animated: true)
        
        
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        CollectionView.dataSource = self
        CollectionView.delegate = self
    }


}

