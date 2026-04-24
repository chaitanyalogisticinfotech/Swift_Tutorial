//
//  ViewController.swift
//  multipleSections
//
//  Created by vijay on 28/01/26.
//

import UIKit

class ViewController: UIViewController, UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout{
    
    @IBOutlet weak var collectionView: UICollectionView!
    
    struct Category {
        let title: String
        let images: [String]
    }

    let categories: [Category] = [
        Category(title: "Nature", images: ["1", "2", "3"]),
        Category(title: "Cars", images: ["car1", "car2", "car3", "car4", "car5"]),
        Category(title: "People", images: ["peo1", "peo2", "peo3", "peo4"])
    ]

        override func viewDidLoad() {
            super.viewDidLoad()

            collectionView.delegate = self
            collectionView.dataSource = self
            collectionView.allowsMultipleSelection = false
            let layout = UICollectionViewFlowLayout()
            layout.sectionInset = UIEdgeInsets(top: 16, left: 16, bottom: 16, right: 16)
            layout.minimumInteritemSpacing = 12
            layout.minimumLineSpacing = 12
            collectionView.collectionViewLayout = layout
        }
    
    func numberOfSections(in collectionView: UICollectionView) -> Int {
            return categories.count
        }

        func collectionView(_ collectionView: UICollectionView,
                            numberOfItemsInSection section: Int) -> Int {
            return categories[section].images.count
        }

        func collectionView(_ collectionView: UICollectionView,
                            cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {

            let cell = collectionView.dequeueReusableCell(
                withReuseIdentifier: "ImageCell",
                for: indexPath
            ) as! ImageCell

            let imageName = categories[indexPath.section].images[indexPath.item]
            cell.imageView.image = UIImage(named: imageName)

            return cell
        }

        func collectionView(_ collectionView: UICollectionView,
                            viewForSupplementaryElementOfKind kind: String,
                            at indexPath: IndexPath) -> UICollectionReusableView {

            if kind == UICollectionView.elementKindSectionHeader {
                let header = collectionView.dequeueReusableSupplementaryView(
                    ofKind: kind,
                    withReuseIdentifier: "SectionHeaderView",
                    for: indexPath
                ) as! SectionHeaderView

                header.titleLabel.text = categories[indexPath.section].title
                return header
            }

            return UICollectionReusableView()
        }
    
//    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
//        if let cell = collectionView.cellForItem(at: indexPath) {
//            cell.contentView.backgroundColor = .systemBlue
//        }
//    }
//    
//    func collectionView(_ collectionView: UICollectionView, didDeselectItemAt indexPath: IndexPath) {
//        if let cell = collectionView.cellForItem(at: indexPath) {
//            cell.contentView.backgroundColor = .clear
//        }
//    }
    
    func collectionView(_ collectionView: UICollectionView,
                            layout collectionViewLayout: UICollectionViewLayout,
                            sizeForItemAt indexPath: IndexPath) -> CGSize {

            let itemsPerRow: CGFloat = 3
            let padding: CGFloat = 16 * 2 + 12 * 2
            let availableWidth = collectionView.bounds.width - padding
            let side = availableWidth / itemsPerRow

            return CGSize(width: side, height: side)
        }

        func collectionView(_ collectionView: UICollectionView,
                            layout collectionViewLayout: UICollectionViewLayout,
                            referenceSizeForHeaderInSection section: Int) -> CGSize {

            return CGSize(width: collectionView.bounds.width, height: 44)
        }
}

