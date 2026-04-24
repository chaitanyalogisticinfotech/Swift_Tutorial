//
//  ViewController.swift
//  Shopping_App_Demo
//
//  Created by Chaitanya on 18/02/26.
//

import UIKit

struct ProductCategory {
    let images: [String]
    let title: String
    let count: String
}

class ViewController: UIViewController, UICollectionViewDelegate, UICollectionViewDataSource,  UICollectionViewDelegateFlowLayout {
    
    
    
    @IBOutlet weak var profileImage: UIImageView!
    
    @IBOutlet weak var Card_Container: UIView!
    @IBOutlet weak var cardContainerBtn: UIButton!
    
    @IBOutlet weak var recentlyCollectionView: UICollectionView!
    @IBOutlet weak var storiesCollectionView: UICollectionView!
    @IBOutlet weak var newItemsCollectionView: UICollectionView!
    @IBOutlet weak var mostPopularCollectionView: UICollectionView!
    @IBOutlet weak var categoriesCollectionView: UICollectionView!
    
    @IBOutlet weak var collectionViewHeightConstraint: NSLayoutConstraint!
    
    @IBOutlet weak var FlashSaleCollectionView: UICollectionView!
    @IBOutlet weak var flashSaleHeightConstraint: NSLayoutConstraint!
    
    @IBOutlet weak var TopProductsCollectionView: UICollectionView!
    
    @IBOutlet weak var justForYouCollectionView: UICollectionView!
    
    @IBOutlet weak var justForYouHeightConstraint: NSLayoutConstraint!
    
    @IBOutlet weak var toPayButton: UIButton!
    @IBOutlet weak var toReceiveButton: UIButton!
    @IBOutlet weak var toReviewButton: UIButton!
    
    
    let recentlyImages: [String] = ["img1", "img2", "img3", "img4", "img5", "img6","img6","img2"]
    let storyImages = ["s1", "s2", "s3", "s4"]
    
    let products = [
        ("p1", "Lorem ipsum dolor sit amet consectetur.", "$17,00"),
        ("p2", "Lorem ipsum dolor sit amet consectetur.", "$32,00"),
        ("p3", "Lorem ipsum dolor sit amet consectetur.", "$21,00")
    ]
    
    let popularItems = [
        ("mp1", "1780", "New"),
        ("mp2", "1780", "Sale"),
        ("mp3", "1780", "Hot"),
        ("mp4", "1780", "off")
    ]
    
    let categories: [ProductCategory] = [
        ProductCategory(images: ["c1", "c2", "c3", "c4"], title: "Clothing", count: "109"),
        ProductCategory(images: ["c5", "c6", "c7", "c8"], title: "Shoes", count: "53"),
        ProductCategory(images: ["c9", "c10", "c11", "c12"], title: "Bags", count: "87"),
        ProductCategory(images: ["c1", "c2", "c3", "c4"], title: "Lingerie", count: "76")
    ]
    
    let flashSaleItems = [
        ("f1", "-20%"),
        ("f1", "-20%"),
        ("f1", "-20%"),
        ("f1", "-20%"),
        ("f1", "-20%"),
        ("f1", "-20%")
    ]
    
    let TopProductsImages: [String] = ["p1", "p2", "p3", "p1", "p2", "p3","p1", "p2"]
    
    let justForYouItems = [
        ("p1", "Lorem ipsum dolor sit amet consectetur.", "$17,00"),
        ("p2", "Lorem ipsum dolor sit amet consectetur.", "$17,00"),
        ("p3", "Lorem ipsum dolor sit amet consectetur.", "$17,00"),
        ("p1", "Lorem ipsum dolor sit amet consectetur.", "$17,00"),
        ("p2", "Lorem ipsum dolor sit amet consectetur.", "$17,00"),
        ("p3", "Lorem ipsum dolor sit amet consectetur.", "$17,00")
    ]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        print("DataSource:", recentlyCollectionView.dataSource ?? "Nothing")
        print(recentlyCollectionView.frame)
        
        recentlyCollectionView.isScrollEnabled = true
        
        profileImage.clipsToBounds = true
        
        Card_Container.layer.cornerRadius = 10
        
        cardContainerBtn.layer.cornerRadius = 50
        cardContainerBtn.clipsToBounds = true
        
        recentlyCollectionView.delegate = self
        recentlyCollectionView.dataSource = self
        
        storiesCollectionView.delegate = self
        storiesCollectionView.dataSource = self
        
        newItemsCollectionView.delegate = self
        newItemsCollectionView.dataSource = self
        
        mostPopularCollectionView.delegate = self
        mostPopularCollectionView.dataSource = self
        
        categoriesCollectionView.collectionViewLayout = CategoryLayout.createStatic2x2Layout()
        categoriesCollectionView.dataSource = self
        categoriesCollectionView.delegate = self
        
        FlashSaleCollectionView.delegate = self
        FlashSaleCollectionView.dataSource = self
        
        TopProductsCollectionView.isScrollEnabled = true
        TopProductsCollectionView.delegate = self
        TopProductsCollectionView.dataSource = self
        
        
        justForYouCollectionView.delegate = self
        justForYouCollectionView.dataSource = self
        
        fixRecentlyLayout()
        fixTopProductsLayout()
        
        
        if let layout = recentlyCollectionView.collectionViewLayout as? UICollectionViewFlowLayout {
            layout.scrollDirection = .horizontal
            layout.minimumLineSpacing = 12
        }
        
        if let layout = storiesCollectionView.collectionViewLayout as? UICollectionViewFlowLayout {
            layout.scrollDirection = .horizontal
            layout.minimumLineSpacing = 16
        }
        
        if let layout = newItemsCollectionView.collectionViewLayout as? UICollectionViewFlowLayout {
            layout.scrollDirection = .horizontal
            layout.minimumLineSpacing = 16
        }
        
        categoriesCollectionView.isScrollEnabled = false
        
        if let layout = FlashSaleCollectionView.collectionViewLayout as? UICollectionViewFlowLayout {
            layout.scrollDirection = .vertical
            layout.minimumLineSpacing = 12
            layout.minimumInteritemSpacing = 12
            layout.sectionInset = .zero
            layout.estimatedItemSize = .zero
        }
        if let layout = TopProductsCollectionView.collectionViewLayout as? UICollectionViewFlowLayout {
            layout.scrollDirection = .horizontal
            layout.minimumLineSpacing = 12
        }
        justForYouCollectionView.collectionViewLayout = JustForYouLayout()
        justForYouCollectionView.isScrollEnabled = false

        FlashSaleCollectionView.isScrollEnabled = false
        
        storiesCollectionView.showsHorizontalScrollIndicator = false
        recentlyCollectionView.showsHorizontalScrollIndicator = false
        TopProductsCollectionView.showsHorizontalScrollIndicator = false
        setupOnlineDot()
    }
    
    private let onlineDot: UIView = {
        let view = UIView()
        view.backgroundColor = .systemGreen
        view.translatesAutoresizingMaskIntoConstraints = false
        view.layer.cornerRadius = 10
        view.layer.borderWidth = 3
        view.layer.borderColor = UIColor.white.cgColor
        view.clipsToBounds = true
        view.isUserInteractionEnabled = false
        return view
    }()
    
    private func setupOnlineDot() {
        
        toReceiveButton.addSubview(onlineDot)
        
        NSLayoutConstraint.activate([
            onlineDot.widthAnchor.constraint(equalToConstant: 17),
            onlineDot.heightAnchor.constraint(equalToConstant: 17),
            onlineDot.topAnchor.constraint(equalTo: toReceiveButton.topAnchor, constant: -3),
            onlineDot.trailingAnchor.constraint(equalTo: toReceiveButton.trailingAnchor, constant: 4)
            //            onlineDot.topAnchor.constraint(equalTo: toReceiveButton.topAnchor, constant: -3),   // move up
            //             onlineDot.trailingAnchor.constraint(equalTo: toReceiveButton.trailingAnchor, constant: 3) // move right
        ])
    }
    
    func collectionView(_ collectionView: UICollectionView,
                        numberOfItemsInSection section: Int) -> Int {
        if collectionView == recentlyCollectionView{
            return recentlyImages.count
        }
        
        else if collectionView == storiesCollectionView {
            return storyImages.count
        }
        else if collectionView == newItemsCollectionView {
            print("Total Product:", products.count)
            return 3
        }
        else if collectionView == mostPopularCollectionView {
            return popularItems.count
        }
        
        else if collectionView == categoriesCollectionView {
            return categories.count
        }
        else if collectionView == FlashSaleCollectionView {
            return flashSaleItems.count
        }
        else if collectionView == TopProductsCollectionView{
            return TopProductsImages.count
        }
        else if collectionView == justForYouCollectionView {
            return justForYouItems.count
        }
        return 0
    }
    
    func collectionView(_ collectionView: UICollectionView,
                        cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        if collectionView == recentlyCollectionView {
            let cell = recentlyCollectionView.dequeueReusableCell(
                withReuseIdentifier: "RecentlyCell",
                for: indexPath
            ) as! RecentlyCell
            
            cell.imgView.image = UIImage(named: recentlyImages[indexPath.item])
            
            return cell
        }
        
        else if collectionView == storiesCollectionView {
            
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "StoryCell",for: indexPath) as! StoryCell
            
            cell.storyImageView.image = UIImage(named: storyImages[indexPath.item])
            
            return cell
        }
        
        else if collectionView == newItemsCollectionView {
            
            let cell = collectionView.dequeueReusableCell(
                withReuseIdentifier: "ProductCell",
                for: indexPath
            ) as! ProductCell
            print("Product cell items:", indexPath.item)
            let item = products[indexPath.item]
            cell.productImageView.image = UIImage(named: item.0)
            cell.descriptionLabel.text = item.1
            cell.priceLabel.text = item.2
            
            return cell
        }
        
        else if collectionView == mostPopularCollectionView {
            
            let cell = collectionView.dequeueReusableCell(
                withReuseIdentifier: "MostPopularCell",
                for: indexPath
            ) as! MostPopularCell
            
            let item = popularItems[indexPath.item]
            cell.productImageView.image = UIImage(named: item.0)
            cell.priceLabel.text = item.1
            cell.tagLabel.text = item.2
            
            return cell
        }
        else if collectionView == categoriesCollectionView {
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "CategoryCell", for: indexPath) as! CategoryCell
            cell.configure(with: categories[indexPath.row])
            
            return cell
        }
        else if collectionView == FlashSaleCollectionView {
            
            let cell = collectionView.dequeueReusableCell(
                withReuseIdentifier: "FlashSaleCell",
                for: indexPath
            ) as! FlashSaleCell
            
            let item = flashSaleItems[indexPath.item]
            
            cell.productImageView.image = UIImage(named: item.0)
            cell.discountLabel.text = item.1
            
            return cell
        }
        
        else if collectionView == TopProductsCollectionView {
            let cell = TopProductsCollectionView.dequeueReusableCell(
                withReuseIdentifier: "TopProductsCell",
                for: indexPath
            ) as! TopProductsCell
            
            cell.imgView2.image = UIImage(named: TopProductsImages[indexPath.item])
            
            return cell
        }
        else if collectionView == justForYouCollectionView {

            let cell = collectionView.dequeueReusableCell(
                withReuseIdentifier: "JustForYouCell",
                for: indexPath
            ) as! JustForYouCell

            let item = justForYouItems[indexPath.item]
            cell.productImageView.image = UIImage(named: item.0)
            cell.descriptionLabel.text = item.1
            cell.priceLabel.text = item.2

            return cell
        }
        
        return UICollectionViewCell()
    }
    
    func fixTopProductsLayout() {
        let layout = UICollectionViewFlowLayout()
        layout.minimumLineSpacing = 12
        layout.minimumInteritemSpacing = 12
        layout.scrollDirection = .horizontal
        layout.sectionInset = UIEdgeInsets(top: 6, left: 8, bottom: 6, right: 8)
        TopProductsCollectionView.collectionViewLayout = layout
    }
    
    func fixRecentlyLayout() {
        let layout = UICollectionViewFlowLayout()
        layout.minimumLineSpacing = 12
        layout.minimumInteritemSpacing = 12
        layout.scrollDirection = .horizontal
        layout.sectionInset = UIEdgeInsets(top: 6, left: 8, bottom: 6, right: 8)
        recentlyCollectionView.collectionViewLayout = layout
    }
    
    func collectionView(_ collectionView: UICollectionView,
                        layout collectionViewLayout: UICollectionViewLayout,
                        sizeForItemAt indexPath: IndexPath) -> CGSize {
        if collectionView == recentlyCollectionView {
            let height = (recentlyCollectionView.frame.height) - 5
            print("height", height)
            return CGSize(width: height, height: height)
        }
        
        else if collectionView == storiesCollectionView {
            
            let spacing: CGFloat = 16
            let visibleItems: CGFloat = 3.2
            
            let totalSpacing = spacing * (visibleItems - 1)
            print("totalSpacing in story",totalSpacing)
            
            let width = (collectionView.frame.width - totalSpacing) / visibleItems
            print("width",width)
            let height = collectionView.frame.height
            print("height",height)
            return CGSize(width: width, height: height)
        }
        
        else if collectionView == newItemsCollectionView {
            
            let spacing: CGFloat = 16
            let visibleItems: CGFloat = 2.2
            
            let totalSpacing = spacing * (visibleItems - 1)
            let width = (collectionView.frame.width - totalSpacing) / visibleItems
            let height = collectionView.frame.height
            print("Product width: \(width) and Height: \(height)")
            return CGSize(width: width, height: height)
        }
        
        else if collectionView == mostPopularCollectionView {
            
            let spacing: CGFloat = 16
            let visibleItems: CGFloat = 3.2
            
            let totalSpacing = spacing * (visibleItems - 1)
            
            let width = (collectionView.frame.width - totalSpacing) / visibleItems
            let height = collectionView.frame.height - 8
            
            return CGSize(width: width, height: height)
            
        }
        else if collectionView == FlashSaleCollectionView {
            
            let inset: CGFloat = 8
            let spacing: CGFloat = 8
            let columns: CGFloat = 3

            let totalWidth = collectionView.bounds.width
                - (inset * 2)
                - (spacing * (columns - 1))

            let width = floor(totalWidth / columns)

            return CGSize(width: width, height: width)
        }
        else if collectionView == mostPopularCollectionView {
            let height = (mostPopularCollectionView.frame.height) - 5
            print("height", height)
            return CGSize(width: height, height: height)
        }
        else if collectionView == justForYouCollectionView {

            let columns: CGFloat = 2
            let spacing: CGFloat = 12

            let totalSpacing = spacing * (columns - 1)
            let width = (collectionView.bounds.width - totalSpacing) / columns

            return CGSize(width: floor(width),
                          height: floor(width) + 60)
        }
        
        return CGSize(width: 50, height: 50)
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()

        updateCollectionHeight(for: categoriesCollectionView,
                               constraint: collectionViewHeightConstraint)

        updateCollectionHeight(for: justForYouCollectionView,
                               constraint: justForYouHeightConstraint)

        updateFlashSaleHeight()
    }
    private func updateCollectionHeight(for collectionView: UICollectionView,
                                        constraint: NSLayoutConstraint) {

        collectionView.layoutIfNeeded()

        let height = collectionView.collectionViewLayout.collectionViewContentSize.height

        if abs(constraint.constant - height) > 1 {
            constraint.constant = height
        }
    }
    private func updateFlashSaleHeight() {

        guard let layout = FlashSaleCollectionView.collectionViewLayout as? UICollectionViewFlowLayout else { return }

        let columns: CGFloat = 3
        let rows: CGFloat = 2

        let spacing = layout.minimumInteritemSpacing
        let inset = layout.sectionInset

        let totalSpacingWidth = spacing * (columns - 1)
        let totalInsetWidth = inset.left + inset.right

        let availableWidth = FlashSaleCollectionView.bounds.width
                            - totalSpacingWidth
                            - totalInsetWidth

        let cellWidth = floor(availableWidth / columns)

        let totalSpacingHeight = layout.minimumLineSpacing * (rows - 1)
        let totalInsetHeight = inset.top + inset.bottom

        let totalHeight = (cellWidth * rows)
                        + totalSpacingHeight
                        + totalInsetHeight

        if abs(flashSaleHeightConstraint.constant - totalHeight) > 1 {
            flashSaleHeightConstraint.constant = totalHeight
        }
    }
}
