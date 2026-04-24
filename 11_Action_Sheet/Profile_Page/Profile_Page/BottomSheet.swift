//
//  BottomSheet.swift
//  Profile_Page
//
//  Created by Chaitanya on 13/02/26.
//

import UIKit
import PhotosUI
import AVFoundation


class BottomSheet: UIViewController, UIImagePickerControllerDelegate, UINavigationControllerDelegate, OptionCellDelegate {
    
    private var selectedImage: UIImage?
    
    @IBOutlet weak var imgProfilePhoto: UIImageView!
    @IBOutlet weak var imgAvtar: UIImageView!
    
    var onGalleryTap: (() -> Void)?
    var onCameraTap: (() -> Void)?

    var onImageUploaded: ((UIImage) -> Void)?

    func didTapOption(title: String) {
        print("Yes")
    }
    
    func pickImageTapped() {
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

    func openPhotoLibrary() {
        let picker = UIImagePickerController()
        picker.sourceType = .photoLibrary
        picker.delegate = self
        present(picker, animated: true)
    }
    
    @IBAction func OpenGallery(_ sender: UIButton) {
        print("Gallery tapped")
        self.pickImageTapped()
    }
  
    
    func openCameraTapped() {
        guard UIImagePickerController.isSourceTypeAvailable(.camera) else {
            print("Camera not available")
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
    
    @IBAction func OpenCamera(_ sender: UIButton) {
        print("Camera tapped")
        self.openCameraTapped()
    }
    
    @IBAction func Cancle(_ sender: UIButton) {
        print("Cancle tapped")
        dismiss(animated: true)
    }
    
   @IBAction func saveTapped(_ sender: UIButton) {
        guard let image = selectedImage,
              let imageData = image.jpegData(compressionQuality: 0.8) else {
            print("No image selected")
            return
        }

        uploadImage(imageData: imageData)
    }

    
    func imagePickerController(
        _ picker: UIImagePickerController,
        didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]
    ) {
        picker.dismiss(animated: true)

        if let image = info[.originalImage] as? UIImage {
            selectedImage = image
            imgProfilePhoto.image = image
        }
    }

    func uploadImage(imageData: Data) {
        let url = URL(string: "http://localhost:3000/upload")!

        var request = URLRequest(url: url)
        request.httpMethod = "POST"

        let boundary = UUID().uuidString
        request.setValue("multipart/form-data; boundary=\(boundary)", forHTTPHeaderField: "Content-Type")
        request.httpBody = createBody(boundary: boundary, data: imageData, mimeType: "image/jpeg", filename: "photo.jpg")

        URLSession.shared.dataTask(with: request) { data, _, error in
            if let error = error {
                print("Upload failed:", error)
                return
            }

            guard let data = data else { return }

            if let json = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
               let imageUrl = json["imageUrl"] as? String {
                print("Uploaded image URL:", imageUrl)
                
                // Option 1: Load from server
                self.loadImage(from: imageUrl)

                // Option 2: Faster: Use selectedImage directly (no network needed)
                // DispatchQueue.main.async {
                //     if let image = self.selectedImage {
                //         self.onImageUploaded?(image)
                //         self.dismiss(animated: true)
                //     }
                // }
            }
        }.resume()
    }

    func createBody(boundary: String, data: Data, mimeType: String, filename: String) -> Data {
        var body = Data()
        body.append("--\(boundary)\r\n".data(using: .utf8)!)
        body.append("Content-Disposition: form-data; name=\"file\"; filename=\"\(filename)\"\r\n".data(using: .utf8)!)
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
                // Update BottomSheet image
                self.imgProfilePhoto.image = image
                
                // Send image back to ViewController
                self.onImageUploaded?(image)
                
                // Close BottomSheet
                self.dismiss(animated: true)
            }
        }.resume()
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
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        
        imgProfilePhoto.layer.cornerRadius = imgProfilePhoto.frame.height / 2
        imgProfilePhoto.clipsToBounds = true
        
        imgAvtar.layer.cornerRadius = imgAvtar.frame.height / 2
        imgAvtar.clipsToBounds = true
        
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
      
    }

}
