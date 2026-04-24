//
//  DetailViewController.swift
//  dropdownCategory
//
//  Created by Chaitanya on 12/02/26.
//

import UIKit

class DetailViewController: UIViewController {

    var selectedItem: ViewController.CategoryItem?
    
    @IBOutlet weak var imgDisplay: UIImageView!
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var lblSubtitle: UILabel!
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = .white
        title = selectedItem?.title
        
        guard let item = selectedItem else { return }
        
        imgDisplay.image = UIImage(named: item.imageName)
        lblTitle.text = item.title
        lblSubtitle.text = item.subtitle
        
        title = item.title
        
    }
    

}
