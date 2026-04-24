//
//  tableViewCell.swift
//  Horizontal_Vertical_Scrolling
//
//  Created by vijay on 30/01/26.
//

import UIKit

class tableViewCell: UITableViewCell, UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {

    @IBOutlet weak var CollectonView: UICollectionView!
    
    var images: [String] = []
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return images.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = CollectonView.dequeueReusableCell(withReuseIdentifier: "collectioncell", for: indexPath) as! CollectionView
        
        cell.imgPhotos.image = UIImage(named: images[indexPath.row])
        
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {

            if self.CollectonView.tag == 1 {
                let width = (collectionView.frame.width / 2) - 5
                return CGSize(width: width, height: 120)
            }
            
            return CGSize(width: 120, height: 120)
    }

    override func awakeFromNib() {
        super.awakeFromNib()
        CollectonView.delegate = self
        CollectonView.dataSource = self
        
        // Create a flow layout to handle spacing
        if let layout = CollectonView.collectionViewLayout as? UICollectionViewFlowLayout {
            layout.scrollDirection = .horizontal
            layout.minimumLineSpacing = 10 // Spacing between the two cells
            layout.minimumInteritemSpacing = 0
        }

            // If you want it to "snap" after scrolling two items, keep paging enabled
            // If you want smooth scrolling, set this to false
        CollectonView.isPagingEnabled = false
        CollectonView.showsHorizontalScrollIndicator = false
        
//        CollectonView.isPagingEnabled = true
//        CollectonView.showsHorizontalScrollIndicator = false
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
    }
}
