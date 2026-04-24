//
//  ViewController.swift
//  UserListApp
//
//  Created by vijay on 05/02/26.
//

import UIKit


class ViewController: UIViewController, UITableViewDataSource, UITableViewDelegate  {

    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var loader: UIActivityIndicatorView!

    var users: [User] = []
    struct EmptyResponse: Decodable {}
    
    @IBAction func addTapped(_ sender: UIButton) {
        let alert = UIAlertController(title: "New User", message: nil, preferredStyle: .alert)
        alert.addTextField { $0.placeholder = "Name" }

        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        alert.addAction(UIAlertAction(title: "Create", style: .default) { _ in
            guard let name = alert.textFields?.first?.text, !name.isEmpty else { return }
            let fullName = name
            let parts = fullName.split(separator: " ", maxSplits: 1)

            let firstName = String(parts.first ?? "")
            let lastName  = parts.count > 1 ? String(parts[1]) : ""

            let newUser = User(
                id: Int.random(in: 1000...9999),
                firstName: firstName,
                lastName: lastName,
            )

            self.users.insert(newUser, at: 0)
            self.tableView.reloadData()
        })

        present(alert, animated: true)
    }
    
    
    // Display the table
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        users.count
    }

    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) -> UITableViewCell {

        let cell = tableView.dequeueReusableCell(withIdentifier: "UserCell", for: indexPath)
        cell.textLabel?.text = users[indexPath.row].name
        return cell
    }
    
    // Edit and Delete Button
    func tableView(_ tableView: UITableView, leadingSwipeActionsConfigurationForRowAt indexPath: IndexPath) -> UISwipeActionsConfiguration? {

        let edit = UIContextualAction(style: .normal, title: "Edit") { [weak self] _, _, completion in
            guard let self = self else { return }

            let user = self.users[indexPath.row]

            let alert = UIAlertController(title: "Edit User", message: nil, preferredStyle: .alert)
            alert.addTextField { $0.text = user.name }

            alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
            alert.addAction(UIAlertAction(title: "Update", style: .default) { _ in
                guard let name = alert.textFields?.first?.text, !name.isEmpty else { return }
                let parts = name.split(separator: " ", maxSplits: 1)
                let firstName = String(parts.first ?? "")
                let lastName = parts.count > 1 ? String(parts[1]) : ""
                self.users[indexPath.row] = User(
                    id: user.id,
                    firstName: firstName,
                    lastName: lastName
                )
                tableView.reloadRows(at: [indexPath], with: .automatic)
            })

            self.present(alert, animated: true)
            completion(true)
        }

        let delete = UIContextualAction(style: .destructive, title: "Delete") { [weak self] _, _, completion in
            guard let self = self else { return }
            self.users.remove(at: indexPath.row)
            tableView.deleteRows(at: [indexPath], with: .automatic)
            completion(true)
        }

        let swipe = UISwipeActionsConfiguration(actions: [edit, delete])
        swipe.performsFirstActionWithFullSwipe = false
        return swipe
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        tableView.dataSource = self
        tableView.delegate = self
        fetchUsers()
        
    }
    
    // https://jsonplaceholder.typicode.com/users
    // https://reqres.in/api/users
    // https://dummyjson.com/users
    
    func fetchUsers() {
        loader.startAnimating()

        Task {
            do {
                let url = URL(string: "https://dummyjson.com/users")!
                let response: UserResponse = try await NetworkManager.shared.request(url: url)

                self.users = response.users
                self.tableView.reloadData()
                self.loader.stopAnimating()
            } catch {
                print(" Decoding error:", error)
                self.loader.stopAnimating()
            }
        }
    }
    


//    func createUser(name: String) {
//        Task {
//            do {
//                let url = URL(string: "https://jsonplaceholder.typicode.com/users")!
//                let body = try JSONEncoder().encode(
//                    User(id: 0, name: name)
//                )
//
//                let createdUser: User = try await NetworkManager.shared.request(
//                    url: url,
//                    method: .post,
//                    body: body
//                )
//
//                // Fake API → manually insert
//                users.insert(createdUser, at: 0)
//                tableView.reloadData()
//            } catch {
//                print(error)
//            }
//        }
//    }
//    
//    func updateUser(user: User, indexPath: IndexPath) {
//        Task {
//            do {
//                let url = URL(string: "https://jsonplaceholder.typicode.com/users/\(user.id)")!
//                let body = try JSONEncoder().encode(user)
//
//                let updatedUser: User = try await NetworkManager.shared.request(
//                    url: url,
//                    method: .put,
//                    body: body
//                )
//
//                // Fake API → update locally
//                self.users[indexPath.row] = updatedUser
//                self.tableView.reloadRows(at: [indexPath], with: .automatic)
//
//                print("Updated:", updatedUser)
//            } catch {
//                print("Update error:", error)
//            }
//        }
//    }
//
//
//    func deleteUser(id: Int) {
//        Task {
//            do {
//                let url = URL(string: "https://jsonplaceholder.typicode.com/users/\(id)")!
//                let _: EmptyResponse = try await NetworkManager.shared.request(
//                    url: url,
//                    method: .delete
//                )
//            } catch {
//                print(error)
//            }
//        }
//    }

}
