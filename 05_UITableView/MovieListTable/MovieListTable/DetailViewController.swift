//
//  DetailViewController.swift
//  MovieListTable
//
//  Created by vijay on 21/01/26.
//

import UIKit

class DetailViewController: UIViewController {

    
    @IBOutlet weak var lblMovieName: UILabel!
    @IBOutlet weak var lblMovieYear: UILabel!
    @IBOutlet weak var imgIcon: UIImageView!
    
    
    var MovName:String? = nil
    var MovYear:String? = nil
    var MovImage:UIImage? = nil

    override func viewDidLoad() {
        super.viewDidLoad()
        
        lblMovieName.text = MovName
        lblMovieYear.text = MovYear
        imgIcon.image = MovImage
        
        
    }
    

 

}
