//
//  UserViewModel.swift
//  Alamofire
//
//  Created by vijay on 09/02/26.
//

import UIKit
import Alamofire

class UserViewModel{
    weak var vc: ViewController?  
    var UserArr = [UserModel]()
    
    func getAllUserDataAF(){
        AF.request("https://jsonplaceholder.typicode.com/users/").response{ response in
            if let data = response.data{
                do{
                    let userResponse = try JSONDecoder().decode([UserModel].self, from: data)
                    self.UserArr.append(contentsOf: userResponse)
                    DispatchQueue.main.async {
                        self.vc?.myTableView.reloadData()
                    }
                    
                }catch let error{
                    print(error.localizedDescription)
                }
            }
        }
    }
    
    func addUserAF(name: String, email: String) {

        let params: [String: Any] = [
            "name": name,
            "email": email
        ]

        AF.request(
            "https://jsonplaceholder.typicode.com/users",
            method: .post,
            parameters: params,
            encoding: JSONEncoding.default
        )
        .responseData { response in

            switch response.result {
            case .success(let data):
                do {
                    let user = try JSONDecoder().decode(UserModel.self, from: data)

                    // jsonplaceholder is fake → add locally
                    self.UserArr.insert(user, at: 0)

                    DispatchQueue.main.async {
                        self.vc?.myTableView.reloadData()
                    }

                } catch {
                    print("Decode error:", error.localizedDescription)
                }

            case .failure(let error):
                print("API error:", error.localizedDescription)
            }
        }
    }

    func deleteUserAF(id: Int, index: Int) {

        AF.request(
            "https://jsonplaceholder.typicode.com/users/\(id)",
            method: .delete
        ).response { _ in

            // Fake API → delete locally
            self.UserArr.remove(at: index)

            DispatchQueue.main.async {
                self.vc?.myTableView.reloadData()
            }
        }
    }
    
    func updateUserAF(id: Int, name: String, email: String) {
        var params: [String: Any] = [
            "name": name,
            "email": email
        ]

        AF.request(
            "https://jsonplaceholder.typicode.com/users/\(id)",
            method: .put,
            parameters: params,
            encoding: JSONEncoding.default
        ).responseData { response in
            switch response.result {
            case .success(let data):
                do {
                    let updatedUser = try JSONDecoder().decode(UserModel.self, from: data)
                    
                    // Update local array
                    if let index = self.UserArr.firstIndex(where: { $0.id == id }) {
                        self.UserArr[index] = updatedUser
                    }

                    DispatchQueue.main.async {
                        self.vc?.myTableView.reloadData()
                    }
                } catch {
                    print("Decoding error: \(error.localizedDescription)")
                }
            case .failure(let error):
                print("Request error: \(error.localizedDescription)")
            }
        }
    }


    func getAllUserData(){
        
        URLSession.shared.dataTask(with: URL(string: "https://jsonplaceholder.typicode.com/users/")!) { (data, response, error) in
            if error == nil{
                if let data = data{
                    do{
                        let userResponse = try JSONDecoder().decode([UserModel].self, from: data)
                        self.UserArr.append(contentsOf: userResponse)
                        DispatchQueue.main.async {
                            self.vc?.myTableView.reloadData()
                        }
                        
                    }catch let error{
                        print(error.localizedDescription)
                    }
                }
            } else{
                print(error?.localizedDescription)
            }
        }.resume()
    }
    
}

