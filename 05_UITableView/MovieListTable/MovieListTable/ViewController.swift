//
//  ViewController.swift
//  MovieListTable
//
//  Created by vijay on 21/01/26.
//

import UIKit

class ViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {

    var MoiveList = ["Homebound","Dhurandhar", "Sitaare Zameen Par", "Kuberaa", "One Battle After Another"]
    var YearList = ["2025","2025","2024","2023","2024"]
    let systemIcons: [String] = [
        "house",
        "person",
        "bell",
        "heart",
        "gear"
    ]
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return MoiveList.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let MovieList:TableViewCell = tableView.dequeueReusableCell(withIdentifier: "MovieList") as! TableViewCell
        MovieList.lblMovieName.text = MoiveList[indexPath.row]
        MovieList.lblMovieYear.text = YearList[indexPath.row]
        MovieList.imgIcons.image = UIImage(systemName: systemIcons[indexPath.row])
        return MovieList
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath){
        
        let details:DetailViewController = self.storyboard?.instantiateViewController(withIdentifier: "DetailViewController") as! DetailViewController
        
        details.MovName = MoiveList[indexPath.row]
        details.MovYear = YearList[indexPath.row]
        details.MovImage = UIImage(systemName: systemIcons[indexPath.row])!
        
        self.navigationController?.pushViewController(details, animated: true )
       
    }
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }


}

