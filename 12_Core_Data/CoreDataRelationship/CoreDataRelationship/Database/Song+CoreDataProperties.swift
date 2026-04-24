//
//  Song+CoreDataProperties.swift
//  CoreDataRelationship
//
//  Created by Chaitanya on 16/02/26.
//
//

public import Foundation
public import CoreData


public typealias SongCoreDataPropertiesSet = NSSet

extension Song {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<Song> {
        return NSFetchRequest<Song>(entityName: "Song")
    }

    @NSManaged public var name: String?
    @NSManaged public var date: String?
    @NSManaged public var singers: Singer?

}

extension Song : Identifiable {

}
