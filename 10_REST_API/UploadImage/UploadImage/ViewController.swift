//
//  ViewController.swift
//  UploadImage
//
//  Created by vijay on 10/02/26.
//

import UIKit
import Photos
import AVFoundation

class ViewController: UIViewController,UIImagePickerControllerDelegate, UINavigationControllerDelegate  {

    
    @IBOutlet weak var imageView: UIImageView!
    
    @IBOutlet weak var uploadButton: UIButton!

    private var selectedImage: UIImage?

    
    override func viewDidLoad() {
        super.viewDidLoad()
       
    }
    
    func openPhotoLibrary() {
        let picker = UIImagePickerController()
        picker.sourceType = .photoLibrary
        picker.delegate = self
        present(picker, animated: true)
    }

    @IBAction func pickImageTapped(_ sender: UIButton) {
        let status = PHPhotoLibrary.authorizationStatus(for: .readWrite)
        
        switch status {
            
        case .authorized, .limited:
            openPhotoLibrary()
            
        case .notDetermined:
            PHPhotoLibrary.requestAuthorization(for: .readWrite) { newStatus in
                DispatchQueue.main.async {
                    if newStatus == .authorized || newStatus == .limited {
                        self.openPhotoLibrary()
                    } else {
                        self.showPermissionAlert()
                    }
                }
            }
            
        case .denied, .restricted:
            showPermissionAlert()
            
        @unknown default:
            break
        }
    }
    func showPermissionAlert() {
        let alert = UIAlertController(
            title: "Permission Denied",
            message: "You don't have photo library permission. Please allow it from Settings.",
            preferredStyle: .alert
        )
        
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        
        alert.addAction(UIAlertAction(title: "Settings", style: .default, handler: { _ in
            if let url = URL(string: UIApplication.openSettingsURLString) {
                UIApplication.shared.open(url)
            }
        }))
        
        present(alert, animated: true)
    }


    func imagePickerController(
        _ picker: UIImagePickerController,
        didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]
    ) {
        picker.dismiss(animated: true)

        if let image = info[.originalImage] as? UIImage {
            selectedImage = image
            imageView.image = image
        }
    }
    
    
    // Camera permission
    @IBAction func openCameraTapped(_ sender: UIButton) {
        
        guard UIImagePickerController.isSourceTypeAvailable(.camera) else {
            print("Camera not available (Simulator?)")
            return
        }
        
        let status = AVCaptureDevice.authorizationStatus(for: .video)
        
        switch status {
            
        case .authorized:
            openCamera()
            
        case .notDetermined:
            AVCaptureDevice.requestAccess(for: .video) { granted in
                DispatchQueue.main.async {
                    if granted {
                        self.openCamera()
                    } else {
                        self.showCameraPermissionAlert()
                    }
                }
            }
            
        case .denied, .restricted:
            showCameraPermissionAlert()
            
        @unknown default:
            break
        }
    }

    func openCamera() {
        let picker = UIImagePickerController()
        picker.sourceType = .camera
        picker.delegate = self
        present(picker, animated: true)
    }

    func showCameraPermissionAlert() {
        let alert = UIAlertController(
            title: "Camera Permission Denied",
            message: "You don't have camera permission. Please allow it from Settings.",
            preferredStyle: .alert
        )
        
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        
        alert.addAction(UIAlertAction(title: "Settings", style: .default, handler: { _ in
            if let url = URL(string: UIApplication.openSettingsURLString) {
                UIApplication.shared.open(url)
            }
        }))
        
        present(alert, animated: true)
    }
    
    @IBAction func viewImagesTapped(_ sender: UIButton) {
        let SecondPage = self.storyboard?.instantiateViewController(withIdentifier: "ImagesViewController") as! ImagesViewController
        
        self.navigationController?.pushViewController(SecondPage, animated: true)
        
    }
    
    @IBAction func uploadTapped(_ sender: UIButton) {
        guard let image = selectedImage,
              let imageData = image.jpegData(compressionQuality: 0.8) else {
            print("No image selected")
            return
        }

        uploadImage(imageData: imageData)
    }
    
    func uploadImage(imageData: Data) {
        let url = URL(string: "http://localhost:3000/upload")!

        var request = URLRequest(url: url)
        request.httpMethod = "POST"

        let boundary = UUID().uuidString
        request.setValue(
            "multipart/form-data; boundary=\(boundary)",
            forHTTPHeaderField: "Content-Type"
        )

        request.httpBody = createBody(
            boundary: boundary,
            data: imageData,
            mimeType: "image/jpeg",
            filename: "photo.jpg"
        )

        URLSession.shared.dataTask(with: request) { data, _, error in
            if let error = error {
                print("Upload failed:", error)
                return
            }

            guard let data = data else { return }

            if let json = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
               let imageUrl = json["imageUrl"] as? String {

                print("Uploaded image URL:", imageUrl)
                self.loadImage(from: imageUrl)
            }
        }.resume()
    }
    
    func createBody(
        boundary: String,
        data: Data,
        mimeType: String,
        filename: String
    ) -> Data {

        var body = Data()

        body.append("--\(boundary)\r\n".data(using: .utf8)!)
        body.append(
            "Content-Disposition: form-data; name=\"file\"; filename=\"\(filename)\"\r\n"
                .data(using: .utf8)!
        )
        body.append("Content-Type: \(mimeType)\r\n\r\n".data(using: .utf8)!)
        body.append(data)
        body.append("\r\n".data(using: .utf8)!)
        body.append("--\(boundary)--\r\n".data(using: .utf8)!)

        return body
    }
    
    func loadImage(from urlString: String) {
        guard let url = URL(string: urlString) else { return }

        URLSession.shared.dataTask(with: url) { data, _, _ in
            guard let data = data,
                  let image = UIImage(data: data) else { return }

            DispatchQueue.main.async {
                self.imageView.image = image
            }
        }.resume()
    }
    
}

