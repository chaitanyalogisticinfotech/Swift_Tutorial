//
//  Singer+CoreDataProperties.swift
//  CoreDataRelationship
//
//  Created by Chaitanya on 16/02/26.
//
//

public import Foundation
public import CoreData


public typealias SingerCoreDataPropertiesSet = NSSet

extension Singer {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<Singer> {
        return NSFetchRequest<Singer>(entityName: "Singer")
    }

    @NSManaged public var name: String?
    @NSManaged public var songs: Song?

}

extension Singer : Identifiable {

}
