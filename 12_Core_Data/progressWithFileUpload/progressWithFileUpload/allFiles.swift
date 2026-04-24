//
//  allFiles.swift
//  progressWithFileUpload
//
//  Created by Chaitanya on 17/02/26.
//

import UIKit

class allFiles: UIViewController {

    @IBOutlet weak var collectionView: UICollectionView!
    var files: [FileModel] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        collectionView.dataSource = self
        collectionView.delegate = self
        
        fetchFiles()
    }
    
    func fetchFiles() {

        guard let url = URL(string: "http://127.0.0.1:3000/files") else { return }
        URLSession.shared.dataTask(with: url) { data, response, error in
            if let error = error {
                print("Fetch error:", error.localizedDescription)
                return
            }
            guard let data = data else { return }
            do {
                let decoded = try JSONDecoder().decode([FileModel].self, from: data)
                DispatchQueue.main.async {
                    self.files = decoded
                    self.collectionView.reloadData()
                }
            } catch {
                print("Decode error:", error.localizedDescription)
            }

        }.resume()
    }
    
    func loadImage(from urlString: String, into imageView: UIImageView) {
        guard let url = URL(string: urlString) else { return }
        URLSession.shared.dataTask(with: url) { data, _, _ in
            guard let data = data,
                  let image = UIImage(data: data) else { return }
            DispatchQueue.main.async {
                imageView.image = image
            }
        }.resume()
    }

    func downloadFile(from urlString: String) {

        guard let url = URL(string: urlString) else { return }
        URLSession.shared.downloadTask(with: url) { localURL, response, error in
            if let error = error {
                print("Download error:", error.localizedDescription)
                return
            }
            guard let localURL = localURL else { return }
            let documents = FileManager.default.urls(
                for: .documentDirectory,
                in: .userDomainMask
            ).first!

            let destination = documents.appendingPathComponent(url.lastPathComponent)
            try? FileManager.default.removeItem(at: destination)
            do {
                try FileManager.default.copyItem(at: localURL, to: destination)
                DispatchQueue.main.async {
                    let alert = UIAlertController(
                        title: "Success",
                        message: "File downloaded successfully.",
                        preferredStyle: .alert
                    )
                    alert.addAction(UIAlertAction(title: "OK", style: .default))
                    self.present(alert, animated: true)
                }
            } catch {
                print("Save error:", error.localizedDescription)
            }

        }.resume()
    }
}

extension allFiles: UICollectionViewDataSource, UICollectionViewDelegate {

    func collectionView(_ collectionView: UICollectionView,
                        numberOfItemsInSection section: Int) -> Int {
        return files.count
    }

    func collectionView(_ collectionView: UICollectionView,
                        cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {

        let cell = collectionView.dequeueReusableCell(
            withReuseIdentifier: "FileCell",
            for: indexPath
        ) as! FileCell

        let file = files[indexPath.row]

        cell.lblName.text = file.fileName
        cell.imgView.image = UIImage(systemName: "doc")

        let lowercasedURL = file.fileUrl.lowercased()

        if lowercasedURL.hasSuffix(".png") ||
           lowercasedURL.hasSuffix(".jpg") ||
           lowercasedURL.hasSuffix(".jpeg") {

            loadImage(from: file.fileUrl, into: cell.imgView)
        }

        cell.downloadAction = { [weak self] in
            self?.downloadFile(from: file.fileUrl)
        }

        cell.copyAction = { [weak self] in
            UIPasteboard.general.string = file.fileUrl

            let alert = UIAlertController(
                title: "Copied",
                message: "Link copied successfully.",
                preferredStyle: .alert
            )
            alert.addAction(UIAlertAction(title: "OK", style: .default))
            self?.present(alert, animated: true)
        }

        return cell
    }

}
