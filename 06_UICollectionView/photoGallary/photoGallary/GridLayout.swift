//
//  GridLayout.swift
//  photoGallary
//
//  Created by vijay on 26/01/26.
//

import UIKit
class GridLayout: UICollectionViewLayout {

    private var cache: [UICollectionViewLayoutAttributes] = []
    private var contentHeight: CGFloat = 0

    override func prepare() {
        guard let collectionView = collectionView else { return }

        cache.removeAll()
        contentHeight = 0

        let spacing: CGFloat = 5
        let columns = 3
        let width = collectionView.bounds.width
        let itemWidth = (width - CGFloat(columns - 1) * spacing) / CGFloat(columns)

        var xOffset: [CGFloat] = []
        for column in 0..<columns {
            xOffset.append(CGFloat(column) * (itemWidth + spacing))
        }

        var yOffset = Array(repeating: CGFloat(0), count: columns)
        var column = 0

        let itemCount = collectionView.numberOfItems(inSection: 0)

        for item in 0..<itemCount {
            let indexPath = IndexPath(item: item, section: 0)

            let frame = CGRect(
                x: xOffset[column],
                y: yOffset[column],
                width: itemWidth,
                height: itemWidth
            )

            let attributes = UICollectionViewLayoutAttributes(forCellWith: indexPath)
            attributes.frame = frame
            cache.append(attributes)

            contentHeight = max(contentHeight, frame.maxY)
            yOffset[column] += itemWidth + spacing

            column = (column + 1) % columns
        }
    }

    override func layoutAttributesForElements(in rect: CGRect)
        -> [UICollectionViewLayoutAttributes]? {
        cache.filter { $0.frame.intersects(rect) }
    }

    override var collectionViewContentSize: CGSize {
        CGSize(width: collectionView!.bounds.width, height: contentHeight)
    }

    override func shouldInvalidateLayout(forBoundsChange newBounds: CGRect) -> Bool {
        true
    }
    
}
