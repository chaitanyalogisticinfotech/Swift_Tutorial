//
//  ViewController.swift
//  dropdownCategory
//
//  Created by vijay on 11/02/26.
//

import UIKit

class ViewController: UIViewController, UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout  {
    
    func collectionView(_ collectionView: UICollectionView,
                        cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        let cell = collectionView.dequeueReusableCell(
            withReuseIdentifier: "CategoryCell",
            for: indexPath
        ) as! CategoryCell
        
        let item = sections[indexPath.section].items[indexPath.item]
        
        cell.iconImageView.image = UIImage(named: item.imageName)
        cell.titleLabel.text = item.title
        cell.subtitleLabel.text = item.subtitle
        
        return cell
    }

    func collectionView(_ collectionView: UICollectionView,
                        numberOfItemsInSection section: Int) -> Int {
        
        return sections[section].isOpen ? sections[section].items.count : 0
    }
    

    struct CategoryItem {
        let imageName: String
        let title: String
        let subtitle: String
    }
    
    struct Section {
        var title: String
        var items: [CategoryItem]
        var isOpen: Bool
    }

    var sections: [Section] = [
        Section(title: "Books",
                items: [
                    CategoryItem(imageName: "1", title: "Funny", subtitle: "Funny books"),
                    CategoryItem(imageName: "1", title: "Action", subtitle: "Action books")
                ],
                isOpen: false),
        
        Section(title: "Nature",
                items: [
                    CategoryItem(imageName: "1", title: "Funny", subtitle: "Funny books"),
                    CategoryItem(imageName: "1", title: "Action", subtitle: "Action books")
                ],
                isOpen: false),
        
        Section(title: "Movie",
                items: [
                    CategoryItem(imageName: "1", title: "Mountains", subtitle: "Nature category"),
                    CategoryItem(imageName: "1", title: "Drama", subtitle: "Movie category")
                ],
                isOpen: false)
    ]

    func numberOfSections(in collectionView: UICollectionView) -> Int {
        return sections.count
    }


     var currentItems: [CategoryItem] = []

    // For CollectionView
    @IBOutlet weak var collectionView: UICollectionView!

    
    func heightForItems(count: Int) -> CGFloat {
        let itemHeight: CGFloat = 90
        let spacing: CGFloat = 8
        return CGFloat(count) * itemHeight + CGFloat(count - 1) * spacing
    }

    func collectionView(_ collectionView: UICollectionView,
                        layout collectionViewLayout: UICollectionViewLayout,
                        sizeForItemAt indexPath: IndexPath) -> CGSize {
        
        return CGSize(width: collectionView.frame.width, height: 90)
    }
    func collectionView(_ collectionView: UICollectionView,
                        layout collectionViewLayout: UICollectionViewLayout,
                        minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        return 8
    }

    func collectionView(_ collectionView: UICollectionView,
                        layout collectionViewLayout: UICollectionViewLayout,
                        minimumInteritemSpacingForSectionAt section: Int) -> CGFloat {
        return 0
    }

    func collectionView(_ collectionView: UICollectionView,
                        viewForSupplementaryElementOfKind kind: String,
                        at indexPath: IndexPath) -> UICollectionReusableView {
        
        let header = collectionView.dequeueReusableSupplementaryView(
            ofKind: kind,
            withReuseIdentifier: "ExpandableHeaderView",
            for: indexPath
        ) as! ExpandableHeaderView
        
        let section = sections[indexPath.section]
        
        header.titleLabel.text = section.title
        
        let rotationAngle: CGFloat = section.isOpen ? .pi : 0
        header.arrowImageView.transform = CGAffineTransform(rotationAngle: rotationAngle)
        
        header.tag = indexPath.section
        
        let tap = UITapGestureRecognizer(target: self,
                                         action: #selector(handleHeaderTap(_:)))
        header.addGestureRecognizer(tap)
        
        return header
    }
    @objc func handleHeaderTap(_ gesture: UITapGestureRecognizer) {
        
        guard let tappedSection = gesture.view?.tag else { return }
        
        // Get the visible header
        let headerIndexPath = IndexPath(item: 0, section: tappedSection)
        if let header = collectionView.supplementaryView(
            forElementKind: UICollectionView.elementKindSectionHeader,
            at: headerIndexPath
        ) as? ExpandableHeaderView {
            
            let isOpening = !sections[tappedSection].isOpen
            
            UIView.animate(withDuration: 0.3,
                           delay: 0,
                           options: [.curveEaseInOut],
                           animations: {
                header.arrowImageView.transform =
                    isOpening ? CGAffineTransform(rotationAngle: .pi) : .identity
            })
        }
        
        collectionView.performBatchUpdates({
            
            for index in 0..<sections.count {
                
                if index == tappedSection {
                    
                    let wasOpen = sections[index].isOpen
                    sections[index].isOpen.toggle()
                    
                    let indexPaths = sections[index].items.indices.map {
                        IndexPath(item: $0, section: index)
                    }
                    
                    if wasOpen {
                        collectionView.deleteItems(at: indexPaths)
                    } else {
                        collectionView.insertItems(at: indexPaths)
                    }
                    
                } else if sections[index].isOpen {
                    
                    sections[index].isOpen = false
                    
                    let indexPaths = sections[index].items.indices.map {
                        IndexPath(item: $0, section: index)
                    }
                    
                    collectionView.deleteItems(at: indexPaths)
                }
            }
            
        }, completion: nil)
    }
    
    func collectionView(_ collectionView: UICollectionView,
                        layout collectionViewLayout: UICollectionViewLayout,
                        insetForSectionAt section: Int) -> UIEdgeInsets {
        
        return UIEdgeInsets(top: 10, left: 16, bottom: 10, right: 16)
    }


    var referenceSizeForHeaderInSection: CGSize {
        return CGSize(width: collectionView.frame.width, height: 50)
    }
    
    func collectionView(_ collectionView: UICollectionView,
                        layout collectionViewLayout: UICollectionViewLayout,
                        referenceSizeForHeaderInSection section: Int) -> CGSize {
        
        return CGSize(width: collectionView.frame.width, height: 50)
    }
    
    func collectionView(_ collectionView: UICollectionView,
                        didSelectItemAt indexPath: IndexPath) {
        
        let selectedItem = sections[indexPath.section].items[indexPath.item]
        
        // Navigate
        let detailVC = storyboard?.instantiateViewController(withIdentifier: "DetailViewController") as! DetailViewController

        detailVC.selectedItem = selectedItem

        navigationController?.pushViewController(detailVC, animated: true)

    }

    override func viewDidLoad() {
        super.viewDidLoad()
        
        collectionView.delegate = self
        collectionView.dataSource = self

    }

}
