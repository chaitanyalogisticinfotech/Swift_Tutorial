//
//  databaseHelper.swift
//  CoreDataRelationship
//
//  Created by Chaitanya on 16/02/26.
//

import Foundation
import CoreData
import UIKit


class databaseHelper {
        
    static let shared = databaseHelper()
    private init() {}
    
    var context: NSManagedObjectContext {
        return (UIApplication.shared.delegate as! AppDelegate)
            .persistentContainer.viewContext
    }
  
    func save() {
        if context.hasChanges {
            do {
                try context.save()
            } catch {
                print(" Save Error:", error)
            }
        }
    }

    /* For Singer Methods */
    
    // Add Singer
    func addSinger(name: String) {
        let singer = Singer(context: context)
        singer.name = name
        save()
    }

    // Fetch Singers
    func fetchSingers() -> [Singer] {
        let request: NSFetchRequest<Singer> = Singer.fetchRequest()
        
        do {
            return try context.fetch(request)
        } catch {
            print("Fetch Singer Error:", error)
            return []
        }
    }

    // Delete Singer
    func deleteSinger(_ singer: Singer) {
        context.delete(singer)
        save()
    }

    /* For Songs Methods */
    // Add Song To Singer
    func addSong(name: String, date: String, singer: Singer) {
        let song = Song(context: context)
        song.name = name
        song.date = date
        song.singers = singer   // relationship
        
        save()
    }

    // Fetch Songs For Singer
    func fetchSongs(for singer: Singer) -> [Song] {
        let request: NSFetchRequest<Song> = Song.fetchRequest()
        request.predicate = NSPredicate(format: "singers == %@", singer)
        
        do {
            return try context.fetch(request)
        } catch {
            print("Fetch Song Error:", error)
            return []
        }
    }

    // Delete Song
    func deleteSong(_ song: Song) {
        context.delete(song)
        save()
    }

}
