//
//  ViewController.swift
//  Horizontal_Vertical_Scrolling
//
//  Created by vijay on 30/01/26.
//

import UIKit
import Foundation

class ViewController: UIViewController, UITableViewDelegate, UITableViewDataSource, UICollectionViewDataSource, UICollectionViewDelegate {

    struct Section{
        let title: String
        let images: [String]
    }
    
    let section1 = Section(title: "All", images: ["N1", "U2", "T3", "T4", "U5"])
    let section2 = Section(title: "Trending", images: ["T1", "T2", "T3", "T4"])
    let section3 = Section(title: "Upcoming", images: ["U1", "U2", "U3", "U4", "U5","U6","U7"])
    let section4 = Section(title: "News", images: ["N1", "N2", "N3", "N4", "N5"])
    
    @IBOutlet weak var tblView: UITableView!
    
    let headerHeight: CGFloat = 44
    var hasUserScrolled = false

    
    @IBOutlet weak var bannerCollectionView: UICollectionView!

    @IBOutlet weak var pageView: UIPageControl!
    
    var Bannerimages = ["1", "2", "3", "4"]
    var timer = Timer()
    var counter = 0

    @objc func collectionView(_ collectionView: UICollectionView,
                        numberOfItemsInSection section: Int) -> Int {
        return Bannerimages.count
    }

    @objc(collectionView:cellForItemAtIndexPath:) func collectionView(_ collectionView: UICollectionView,
                        cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {

        let cell = bannerCollectionView.dequeueReusableCell(
            withReuseIdentifier: "BannerViewCell",
            for: indexPath
        ) as! BannerViewCell

        cell.imgBanner.image = UIImage(named: Bannerimages[indexPath.row])
        return cell
    }


    @objc func changeImage() {
             
         if counter < Bannerimages.count {
              let index = IndexPath.init(item: counter, section: 0)
              self.bannerCollectionView.scrollToItem(at: index, at: .centeredHorizontally, animated: true)
              pageView.currentPage = counter
              counter += 1
         } else {
              counter = 0
              let index = IndexPath.init(item: counter, section: 0)
              self.bannerCollectionView.scrollToItem(at: index, at: .centeredHorizontally, animated: false)
               pageView.currentPage = counter
               counter = 1
           }
      }
    
//    func startTimer() {
//
//        let timer =  Timer.scheduledTimer(timeInterval: 3.0, target: self, selector: #selector(self.scrollAutomatically), userInfo: nil, repeats: true)
//    }
//
//
//    @objc func scrollAutomatically(_ timer1: Timer) {
//
//        if let coll  = bannerCollectionView {
//            for cell in coll.visibleCells {
//                let indexPath: IndexPath? = coll.indexPath(for: cell)
//                if ((indexPath?.row)! < Bannerimages.count - 1){
//                    let indexPath1: IndexPath?
//                    indexPath1 = IndexPath.init(row: (indexPath?.row)! + 1, section: (indexPath?.section)!)
//
//                    coll.scrollToItem(at: indexPath1!, at: .right, animated: true)
//                }
//                else{
//                    let indexPath1: IndexPath?
//                    indexPath1 = IndexPath.init(row: 0, section: (indexPath?.section)!)
//                    coll.scrollToItem(at: indexPath1!, at: .left, animated: true)
//                }
//
//            }
//        }
//    }
    
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        if !hasUserScrolled {
            hasUserScrolled = true
            tblView.beginUpdates()
            tblView.endUpdates()
        }
    }

    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        let headerHeight: CGFloat = 44
        let safeAreaHeight = view.safeAreaLayoutGuide.layoutFrame.height
        let availableHeight = safeAreaHeight - (headerHeight * 4)


        if indexPath.section < 3 {
            return availableHeight / 3
        }
        
        if indexPath.section == 3 {
            return hasUserScrolled ? availableHeight / 3 : 0
        }

        return 0
    }

    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return 44
    }

    
    func numberOfSections(in tableView: UITableView) -> Int {
        return 4
    }
    
//    func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? {
//        let titles = [section1.title, section2.title, section3.title, section4.title]
//        return titles[section]
//    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 1
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tblView.dequeueReusableCell(withIdentifier: "cell", for: indexPath) as! tableViewCell
        
        switch indexPath.section {
        case 0:
            cell.images = section1.images
        case 1:
            cell.images = section2.images
        case 2:
            cell.images = section3.images
        case 3:
            cell.images = section4.images
        default:
            break
        }
        
        cell.CollectonView.reloadData()
        cell.CollectonView.tag = indexPath.section
        
        return cell 
    }
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        let headerView = UIView()
        let titles = [section1.title, section2.title, section3.title, section4.title]
//        headerView.backgroundColor = .systemGray5 // Optional: set a background color

        let button = UIButton(type: .system)
        button.setTitle("View All", for: .normal)
        button.tag = section
        button.addTarget(self, action: #selector(handleHeaderButtonTap(_:)), for: .touchUpInside)

        // Add button to the header view and set up constraints (using Auto Layout is best)
        headerView.addSubview(button)
        button.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            button.trailingAnchor.constraint(equalTo: headerView.trailingAnchor, constant: -16),
            button.centerYAnchor.constraint(equalTo: headerView.centerYAnchor)
        ])

        // Add a label if needed
        let label = UILabel()
        label.text = titles[section]
        headerView.addSubview(label)
        label.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            label.leadingAnchor.constraint(equalTo: headerView.leadingAnchor, constant: 16),
            label.centerYAnchor.constraint(equalTo: headerView.centerYAnchor)
        ])

        return headerView
    }
    
    @objc func handleHeaderButtonTap(_ sender: UIButton) {
        print("Button tapped in section header")
        print("Section \(sender)")
        print("Section Button\(sender.tag)")
        
        let imagesPage: ImagesViewController = self.storyboard?.instantiateViewController(identifier: "ImagesViewController") as! ImagesViewController
        let imagesArray = [section1.images,section2.images,section3.images,section4.images]
        imagesPage.images = imagesArray[sender.tag]
        self.navigationController?.pushViewController(imagesPage, animated: true)

    }

    override func viewDidLoad() {
        super.viewDidLoad()
        tblView.delegate = self
        tblView.dataSource = self
        
        bannerCollectionView.dataSource = self
        bannerCollectionView.delegate = self
        
        pageView.numberOfPages = Bannerimages.count
        pageView.currentPage = 0
        DispatchQueue.main.async {
              self.timer = Timer.scheduledTimer(timeInterval: 3.0, target: self, selector: #selector(self.changeImage), userInfo: nil, repeats: true)
        }
    }
}
