//
//  ViewController.swift
//  Multiple_TextField
//
//  Created by vijay on 29/01/26.
//

import UIKit

class ViewController: UIViewController, UICollectionViewDataSource,UICollectionViewDelegate, UICollectionViewDelegateFlowLayout, UITextFieldDelegate {

    @IBOutlet weak var collectionView: UICollectionView!

    let totalFields = 20
    var activeIndexPath: IndexPath?
    
    func collectionView(_ collectionView: UICollectionView,
                           numberOfItemsInSection section: Int) -> Int {
           return totalFields
       }

    func collectionView(_ collectionView: UICollectionView,
                           cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {

        let cell = collectionView.dequeueReusableCell( withReuseIdentifier: "FormCell", for: indexPath) as! FormCell

        cell.textField.placeholder = "Field \(indexPath.item + 1)"
        cell.textField.delegate = self
        cell.textField.tag = indexPath.item

   
        cell.textField.returnKeyType = indexPath.item == totalFields - 1 ? .done : .next
        return cell
    }

    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout,sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(
            width: collectionView.bounds.width,
            height: 44
        )
    }

    func textFieldDidBeginEditing(_ textField: UITextField) {
        activeIndexPath = IndexPath(item: textFieldœ.tag, section: 0)
    }

    func textFieldShouldReturn(_ textField: UITextField) -> Bool {

        let nextTag = textField.tag + 1

        if nextTag < totalFields {
            let nextIndexPath = IndexPath(item: nextTag, section: 0)
            if let cell = collectionView.cellForItem(at: nextIndexPath) as? FormCell {
                cell.textField.becomeFirstResponder()
            }
        } else {
            textField.resignFirstResponder()
        }

        return true
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(keyboardWillShow),
            name: UIResponder.keyboardWillShowNotification,
            object: nil
        )

        NotificationCenter.default.addObserver(
            self,
            selector: #selector(keyboardWillHide),
            name: UIResponder.keyboardWillHideNotification,
            object: nil
        )
    }
    
    @objc func keyboardWillShow(_ notification: Notification) {
        guard let frame = notification.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? CGRect else { return }

        collectionView.contentInset.bottom = frame.height
        collectionView.scrollIndicatorInsets.bottom = frame.height

        if let indexPath = activeIndexPath {
            collectionView.scrollToItem(at: indexPath,
                                        at: .centeredVertically,
                                        animated: true)
        }
    }

    @objc func keyboardWillHide() {
        collectionView.contentInset.bottom = 0
        collectionView.scrollIndicatorInsets.bottom = 0
    }

}

