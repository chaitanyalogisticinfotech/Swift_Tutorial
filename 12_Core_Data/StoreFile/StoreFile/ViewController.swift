//
//  ViewController.swift
//  StoreFile
//
//  Created by Chaitanya on 17/02/26.
//

import UIKit
import CoreData
internal import UniformTypeIdentifiers


class ViewController: UIViewController, UIDocumentPickerDelegate, URLSessionTaskDelegate {

    @IBOutlet weak var progressView: UIProgressView!
    @IBOutlet weak var lblProgress: UILabel!
    
    var selectedFileURL: URL?
    var uploadTask: URLSessionUploadTask?

    override func viewDidLoad() {
        super.viewDidLoad()
        
    }
    
    @IBAction func selectFileTapped(_ sender: UIButton) {
        let picker = UIDocumentPickerViewController(forOpeningContentTypes: [.data])
        picker.delegate = self
        present(picker, animated: true)
    }

    
    func documentPicker(_ controller: UIDocumentPickerViewController, didPickDocumentsAt urls: [URL]) {
        selectedFileURL = urls.first
        uploadFile()
    }

    func uploadFile() {
        
        guard let fileURL = selectedFileURL else { return }
        let url = URL(string: "http://localhost:3000/upload")!
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        let session = URLSession(configuration: .default, delegate: self, delegateQueue: .main)
        uploadTask = session.uploadTask(with: request, fromFile: fileURL)
        uploadTask?.resume()
    }
    
    func urlSession(_ session: URLSession,
                    task: URLSessionTask,
                    didSendBodyData bytesSent: Int64,
                    totalBytesSent: Int64,
                    totalBytesExpectedToSend: Int64) {
        
        let progress = Float(totalBytesSent) / Float(totalBytesExpectedToSend)
        progressView.progress = progress
        lblProgress.text = "\(Int(progress * 100)) %"
    }
    
    func urlSession(_ session: URLSession,
                    task: URLSessionTask,
                    didCompleteWithError error: Error?) {
        
        if error == nil {
            print("Upload Success")
            saveToCoreData()
        } else {
            print("Upload Failed: \(error!.localizedDescription)")
        }
    }


    func saveToCoreData() {
        
        guard let appDelegate = UIApplication.shared.delegate as? AppDelegate else { return }
        let context = appDelegate.persistentContainer.viewContext
        
        let file = UploadedFile(context: context)
        file.id = UUID()
        file.fileName = selectedFileURL?.lastPathComponent
        file.fileURL = selectedFileURL?.absoluteString
        file.uploadDate = Date()
       
        do {
            try context.save()
            print("Saved Successfully")
        } catch {
            print("Core Data Save Error")
        }
    }


}

