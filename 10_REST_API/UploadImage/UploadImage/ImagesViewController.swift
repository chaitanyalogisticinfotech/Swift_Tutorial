//
//  ImagesViewController.swift
//  UploadImage
//
//  Created by vijay on 10/02/26.
//

import UIKit

class ImagesViewController: UIViewController {

    @IBOutlet weak var collectionView: UICollectionView!

    private var imageUrls: [String] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Uploaded Images"

        collectionView.dataSource = self
        collectionView.delegate = self

        fetchImages()
    }
    
    func fetchImages() {
        let url = URL(string: "http://localhost:3000/images")!

        URLSession.shared.dataTask(with: url) { data, _, error in
            if let error = error {
                print("Failed to fetch images:", error)
                return
            }

            guard let data = data,
                  let urls = try? JSONDecoder().decode([String].self, from: data)
            else {
                print("Invalid response")
                return
            }

            DispatchQueue.main.async {
                self.imageUrls = urls
                self.collectionView.reloadData()
            }
        }.resume()
    }
    
    func loadImage(urlString: String, imageView: UIImageView) {
        guard let url = URL(string: urlString) else { return }

        URLSession.shared.dataTask(with: url) { data, _, _ in
            guard let data = data,
                  let image = UIImage(data: data) else { return }

            DispatchQueue.main.async {
                imageView.image = image
            }
        }.resume()
    }


    

}
extension ImagesViewController: UICollectionViewDataSource {

    func collectionView(_ collectionView: UICollectionView,
                        numberOfItemsInSection section: Int) -> Int {
        imageUrls.count
    }

    func collectionView(_ collectionView: UICollectionView,
                        cellForItemAt indexPath: IndexPath)
    -> UICollectionViewCell {

        let cell = collectionView.dequeueReusableCell(
            withReuseIdentifier: "ImageCell",
            for: indexPath
        )

        let imageView = cell.contentView.subviews.first as! UIImageView
        imageView.image = nil

        loadImage(
            urlString: imageUrls[indexPath.item],
            imageView: imageView
        )
        cell.contentView.layer.cornerRadius = 10
        return cell
    }
}

extension ImagesViewController: UICollectionViewDelegateFlowLayout {

    func itemsPerRow() -> CGFloat {
        let isLandscape = view.bounds.width > view.bounds.height
        return isLandscape ? 5 : 3
    }
    
    func collectionView(_ collectionView: UICollectionView,
                        layout collectionViewLayout: UICollectionViewLayout,
                        sizeForItemAt indexPath: IndexPath) -> CGSize {

        let itemsPerRow = itemsPerRow()
        let totalSpacing: CGFloat = 16 * (itemsPerRow + 1)
        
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

}
