//
//  ViewController.swift
//  Vertical_Horizonatal_Scrolling
//
//  Created by vijay on 02/02/26.
//

import UIKit

class ViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {

    @IBOutlet weak var tableView: UITableView!
    
    struct Section {
        let title: String
        let images: [String]
    }

    var hasScrolled = false

    let sections: [Section] = [
        Section(title: "Section 1", images: ["1","1","1"]),
        Section(title: "Section 2", images: ["1","1","1"]),
        Section(title: "Section 3", images: ["1","1","1"]),
        Section(title: "Section 4", images: ["1","1","1"])
    ]

    func numberOfSections(in tableView: UITableView) -> Int {
        return sections.count
    }
    
    func tableView(_ tableView: UITableView,
                   numberOfRowsInSection section: Int) -> Int {
        return 1
    }
    
    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) -> UITableViewCell {

        let cell = tableView.dequeueReusableCell(
            withIdentifier: "HorizontalTableCell",
            for: indexPath
        ) as! HorizontalTableCell

        cell.configure(images: sections[indexPath.section].images)

        return cell
    }
    
    func tableView(_ tableView: UITableView,
                   viewForHeaderInSection section: Int) -> UIView? {

        let view = UIView()
        view.backgroundColor = .systemBackground

        let label = UILabel()
        label.text = sections[section].title
        label.font = .boldSystemFont(ofSize: 18)

        label.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(label)

        NSLayoutConstraint.activate([
            label.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            label.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -8)
        ])

        return view
    }
    
    func tableView(_ tableView: UITableView,
                   heightForHeaderInSection section: Int) -> CGFloat {
        return 50
    }
    
    func tableView(_ tableView: UITableView,
                   heightForRowAt indexPath: IndexPath) -> CGFloat {

        if indexPath.section == 3 && !hasScrolled {
            return 0   // only title visible
        }

        return 200
    }

    func scrollViewDidScroll(_ scrollView: UIScrollView) {

        if scrollView.contentOffset.y > 40 && !hasScrolled {
            hasScrolled = true

            tableView.reloadSections(
                IndexSet(integer: 3),
                with: .automatic
            )
        }
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        tableView.delegate = self
        tableView.dataSource = self
    }


}

