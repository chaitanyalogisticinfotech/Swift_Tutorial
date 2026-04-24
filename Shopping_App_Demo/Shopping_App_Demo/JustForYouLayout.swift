//
//  JustForYouLayout.swift
//  Shopping_App_Demo
//
//  Created by Chaitanya on 24/02/26.
//

import UIKit

class JustForYouLayout: UICollectionViewFlowLayout {

    override func prepare() {
        super.prepare()

        guard let collectionView = collectionView else { return }

        let columns: CGFloat = 2
        let spacing: CGFloat = 12

        minimumLineSpacing = spacing
        minimumInteritemSpacing = spacing
        sectionInset = .zero
        scrollDirection = .vertical

        let totalSpacing = spacing * (columns - 1)
        let width = (collectionView.bounds.width - totalSpacing) / columns

        itemSize = CGSize(width: (width), height: floor(width) + 60)
    }
}
