//
//  SongListVC.swift
//  CoreDataRelationship
//
//  Created by Chaitanya on 16/02/26.
//

import UIKit

class SongListVC: UIViewController{

    @IBOutlet weak var tableView: UITableView!
    
    var selectedSinger: Singer!
    var songs: [Song] = []
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        title = selectedSinger.name
        
        tableView.delegate = self
        tableView.dataSource = self
        
        songs = databaseHelper.shared.fetchSongs(for: selectedSinger)
    }
    

    @IBAction func addSongTapped(_ sender: UIButton) {
        
        guard selectedSinger != nil else {
            print("selectedSinger is nil")
            return
        }
        
        let alert = UIAlertController(title: "Add Song",
                                      message: nil,
                                      preferredStyle: .alert)
        
        alert.addTextField { $0.placeholder = "Song Name" }
        alert.addTextField { $0.placeholder = "Release Date" }
        
        let saveAction = UIAlertAction(title: "Save", style: .default) { _ in
            
            guard let name = alert.textFields?[0].text?.trimmingCharacters(in: .whitespaces),
                  let date = alert.textFields?[1].text?.trimmingCharacters(in: .whitespaces),
                  !name.isEmpty,
                  !date.isEmpty else {
                return
            }
            
            databaseHelper.shared.addSong(name: name,
                                          date: date,
                                          singer: self.selectedSinger)
            
            self.songs = databaseHelper.shared.fetchSongs(for: self.selectedSinger)
            self.tableView.reloadData()
        }
        
        alert.addAction(saveAction)
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        
        present(alert, animated: true)
    }

}

extension SongListVC: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView,
                   numberOfRowsInSection section: Int) -> Int {
        return songs.count
    }
    
    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = tableView.dequeueReusableCell(withIdentifier: "SongCell", for: indexPath)
        
        let song = songs[indexPath.row]
        cell.textLabel?.text = "\(song.name ?? "") - \(song.date ?? "")"
        
        return cell
    }
    
    func tableView(_ tableView: UITableView,
                   commit editingStyle: UITableViewCell.EditingStyle,
                   forRowAt indexPath: IndexPath) {
        
        if editingStyle == .delete {
            databaseHelper.shared.deleteSong(songs[indexPath.row])
            songs.remove(at: indexPath.row)
            tableView.deleteRows(at: [indexPath], with: .automatic)
        }
    }
}
