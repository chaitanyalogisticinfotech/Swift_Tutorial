//
//  ViewController.swift
//  MoreContent
//
//  Created by vijay on 09/02/26.
//

import UIKit

class ViewController: UIViewController {
    
    @IBOutlet weak var tableView: UITableView!
    
   
    private var articles: [Article] = []
    private var nextPageURL: String?
    private var isLoading = false
    private var canLoadMore = true

    private let refreshControl = UIRefreshControl()
    
    private let queries = ["space", "nasa", "spacex", "mars", "astronomy"]
    private var queryIndex = 0

    override func viewDidLoad() {
        super.viewDidLoad()

        tableView.delegate = self
        tableView.dataSource = self

        setupRefreshControl()
        fetchNews()
    }
    private func setupRefreshControl() {
        refreshControl.addTarget(self, action: #selector(handleRefresh), for: .valueChanged)
        tableView.refreshControl = refreshControl
    }

    @objc private func handleRefresh() {
        guard !isLoading else {
            refreshControl.endRefreshing()
            return
        }

        queryIndex = (queryIndex + 1) % queries.count

        articles.removeAll()
        nextPageURL = nil
        canLoadMore = true
        tableView.reloadData()

        fetchNews()
    }
    
    private func fetchNews() {
         guard !isLoading, canLoadMore else { return }
         isLoading = true

         let urlString: String
         if let next = nextPageURL {
             urlString = next
         } else {
             urlString = "https://serpapi.com/search.json?engine=google_news&q=\(queries[queryIndex])"

         }

         guard let url = URL(string: urlString) else {
             isLoading = false
             return
         }

         URLSession.shared.dataTask(with: url) { [weak self] data, _, error in
             guard let self = self else { return }

             DispatchQueue.main.async {
                 self.refreshControl.endRefreshing()
             }

             guard let data = data, error == nil else {
                 self.isLoading = false
                 return
             }

             do {
                 let response = try JSONDecoder().decode(SerpResponse.self, from: data)

                 guard let newArticles = response.news_results, !newArticles.isEmpty else {
                     self.canLoadMore = false
                     self.isLoading = false
                     return
                 }


                 DispatchQueue.main.async {
                     self.articles.append(contentsOf: newArticles)
                     self.tableView.reloadData()

//                     self.nextPageURL = response.serpapi_pagination?.next
                     self.nextPageURL = response.serpapi_pagination?.next
                     self.canLoadMore = self.nextPageURL != nil

                     self.isLoading = false
                 }

             } catch {
                 self.isLoading = false
                 print("DECODING ERROR:", error)
                 print(String(data: data, encoding: .utf8) ?? "")
             }
         }.resume()
     }
}

extension ViewController: UITableViewDelegate {

    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        let offsetY = scrollView.contentOffset.y
        let contentHeight = scrollView.contentSize.height
        let height = scrollView.frame.size.height

        guard !isLoading, canLoadMore else { return }

        if offsetY > contentHeight - height * 1.5 {
            fetchNews()
        }
    }

}

extension ViewController: UITableViewDataSource {

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return articles.count
    }

    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) -> UITableViewCell {

        let cell = tableView.dequeueReusableCell(
            withIdentifier: "NewsCell",
            for: indexPath
        )

        cell.textLabel?.numberOfLines = 0
        cell.textLabel?.text = articles[indexPath.row].title ?? "No title"

        return cell
    }
}
