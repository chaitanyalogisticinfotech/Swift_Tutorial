//
//  ViewController.swift
//  InfiniteScrolling
//
//  Created by vijay on 10/02/26.
//

import UIKit

class ViewController: UIViewController {

    var allTodos: [Todo] = []
    var displayTodos: [Todo] = []

    var page = 1
    let limit = 20
    var index = 0

    let refreshControl = UIRefreshControl()

    
    @IBOutlet weak var MyTable: UITableView!
    
    func loadMore() {
        let end = min(index + limit, allTodos.count)
        displayTodos.append(contentsOf: allTodos[index..<end])
        index = end
        MyTable.reloadData()
        hideLoader()
    }
    
    func fetchTodos(page: Int = 1) {
        let url = URL(string: "https://jsonplaceholder.typicode.com/todos")!

        URLSession.shared.dataTask(with: url) { data, _, error in
            if let error = error {
                print("Error:", error)
                DispatchQueue.main.async {
                    self.refreshControl.endRefreshing()
                    self.hideLoader()
                }
                return
            }

            guard let data = data else {
                DispatchQueue.main.async {
                    self.refreshControl.endRefreshing()
                    self.hideLoader()
                }
                return
            }

            do {
                let result = try JSONDecoder().decode([Todo].self, from: data)

                DispatchQueue.main.async {
                    if page == 1 {
                        self.allTodos = result
                        self.displayTodos.removeAll()
                        self.index = 0
                    } else {
                        self.allTodos.append(contentsOf: result)
                    }

                    self.loadMore()
                    self.refreshControl.endRefreshing()
                }
            } catch {
                print("Decoding error:", error)
                DispatchQueue.main.async {
                    self.refreshControl.endRefreshing()
                    self.hideLoader()
                }
            }
        }.resume()
    }
    
    func showLoader() {
        let spinner = UIActivityIndicatorView(style: .medium)
        spinner.startAnimating()
        spinner.frame = CGRect(x: 0, y: 0,
                               width: MyTable.frame.width,
                               height: 50)
        MyTable.tableFooterView = spinner
    }

    func hideLoader() {
        MyTable.tableFooterView = nil
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        
        MyTable.delegate = self
        MyTable.dataSource = self

        refreshControl.addTarget(self, action: #selector(refreshData), for: .valueChanged)
        MyTable.refreshControl = refreshControl

        fetchTodos(page: page)
    }

    @objc func refreshData() {
         page = 1
         index = 0
         allTodos.removeAll()
         displayTodos.removeAll()
         MyTable.reloadData()
         fetchTodos(page: page)
     }
}

extension ViewController: UITableViewDelegate, UITableViewDataSource {

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return displayTodos.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {

        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
        cell.textLabel?.text = displayTodos[indexPath.row].title
        return cell
    }

    func tableView(_ tableView: UITableView,
                   willDisplay cell: UITableViewCell,
                   forRowAt indexPath: IndexPath) {

        if indexPath.row == displayTodos.count - 1 && index < allTodos.count {
            showLoader()
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                self.page += 1
                self.fetchTodos(page: self.page)
            }
        }
    }
}
