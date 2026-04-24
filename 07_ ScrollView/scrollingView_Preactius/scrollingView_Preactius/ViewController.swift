//
//  ViewController.swift
//  scrollingView_Preactius
//
//  Created by vijay on 29/01/26.
//

import UIKit

class ViewController: UIViewController {
    
    
    private let scrollView = UIScrollView()
    private let contentView = UIView()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = .white

        setupScrollView()
        setupImages()
    }
    
    
    private func setupScrollView() {
            scrollView.translatesAutoresizingMaskIntoConstraints = false
            contentView.translatesAutoresizingMaskIntoConstraints = false

            view.addSubview(scrollView)
            scrollView.addSubview(contentView)

            NSLayoutConstraint.activate([
                // ScrollView fills screen
                scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
                scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
                scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
                scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),

                // ContentView constraints
                contentView.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor),
                contentView.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor),
                contentView.leadingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.leadingAnchor),
                contentView.trailingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.trailingAnchor),

                // THIS enables vertical scrolling
                contentView.widthAnchor.constraint(equalTo: scrollView.frameLayoutGuide.widthAnchor)
            ])
        }

        private func setupImages() {
            let imageNames = ["1", "1", "1"]
            var previousImage: UIImageView? = nil

            for name in imageNames {
                let imageView = UIImageView()
                imageView.translatesAutoresizingMaskIntoConstraints = false
                imageView.image = UIImage(named: name)
                imageView.contentMode = .scaleAspectFill
                imageView.clipsToBounds = true
                imageView.backgroundColor = .lightGray 

                contentView.addSubview(imageView)

                NSLayoutConstraint.activate([
                    imageView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
                    imageView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
                    imageView.heightAnchor.constraint(equalToConstant: 250)
                ])

                if let previous = previousImage {
                    imageView.topAnchor.constraint(equalTo: previous.bottomAnchor, constant: 20).isActive = true
                } else {
                    imageView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 20).isActive = true
                }

                previousImage = imageView
            }

            // 🔥 THIS IS WHAT ENABLES SCROLLING
            previousImage?.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -20).isActive = true
        }

}

