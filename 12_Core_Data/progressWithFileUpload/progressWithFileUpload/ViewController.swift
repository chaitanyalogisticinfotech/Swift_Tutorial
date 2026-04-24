//
//  ViewController.swift
//  progressWithFileUpload
//
//  Created by Chaitanya on 17/02/26.
//

import UIKit
import UniformTypeIdentifiers

class ViewController: UIViewController, UIDocumentPickerDelegate, URLSessionTaskDelegate {

    @IBOutlet weak var lblFileName: UILabel!
    @IBOutlet weak var progressView: UIProgressView!

    var selectedFileURL: URL?
    var uploadTask: URLSessionUploadTask?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        progressView.isHidden = true
        progressView.progress = 0
    }

    @IBAction func chooseFileTapped(_ sender: UIButton) {
        let types: [UTType] = [.image, .pdf, .data]
        let picker = UIDocumentPickerViewController(forOpeningContentTypes: types)
        picker.delegate = self
        present(picker, animated: true)
    }

    
    func documentPicker(_ controller: UIDocumentPickerViewController, didPickDocumentsAt urls: [URL]) {
        guard let url = urls.first else { return }
        selectedFileURL = url
        lblFileName.text = url.lastPathComponent
    }
    
    @IBAction func uploadTapped(_ sender: UIButton) {
        guard let fileURL = selectedFileURL else {
            print("No file selected")
            return
        }

        progressView.isHidden = false
        progressView.progress = 0

        let serverURL = URL(string: "http://127.0.0.1:3000/upload")!
        var request = URLRequest(url: serverURL)
        request.httpMethod = "POST"

        let boundary = UUID().uuidString
        request.setValue("multipart/form-data; boundary=\(boundary)", forHTTPHeaderField: "Content-Type")

        var body = Data()

        let filename = fileURL.lastPathComponent
        let mimeType = "application/octet-stream"
        let fileData = try! Data(contentsOf: fileURL)

        body.append("--\(boundary)\r\n".data(using: .utf8)!)
        body.append("Content-Disposition: form-data; name=\"file\"; filename=\"\(filename)\"\r\n".data(using: .utf8)!)
        body.append("Content-Type: \(mimeType)\r\n\r\n".data(using: .utf8)!)
        body.append(fileData)
        body.append("\r\n".data(using: .utf8)!)
        body.append("--\(boundary)--\r\n".data(using: .utf8)!)

        let config = URLSessionConfiguration.default
        let session = URLSession(configuration: config, delegate: self, delegateQueue: nil)

        uploadTask = session.uploadTask(with: request, from: body)
        uploadTask?.resume()
        lblFileName.text = "No File Selected"
    }

    func urlSession(_ session: URLSession,
                    task: URLSessionTask,
                    didCompleteWithError error: Error?) {

        DispatchQueue.main.async {
            self.progressView.isHidden = true
        }
    }

    @IBAction func nextPage(_ sender: Any) {
        let nextPage = storyboard?.instantiateViewController(withIdentifier: "allFiles") as! allFiles
        navigationController?.pushViewController(nextPage, animated: true)
    }
}

