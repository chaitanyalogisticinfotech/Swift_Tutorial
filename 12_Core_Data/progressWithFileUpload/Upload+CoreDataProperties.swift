//
//  Upload+CoreDataProperties.swift
//  progressWithFileUpload
//
//  Created by Chaitanya on 17/02/26.
//
//

public import Foundation
public import CoreData


public typealias UploadCoreDataPropertiesSet = NSSet

extension Upload {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<Upload> {
        return NSFetchRequest<Upload>(entityName: "Upload")
    }

    @NSManaged public var id: UUID?
    @NSManaged public var filename: String?
    @NSManaged public var fileurl: String?
    @NSManaged public var uploadtime: Date?

}

extension Upload : Identifiable {

}
