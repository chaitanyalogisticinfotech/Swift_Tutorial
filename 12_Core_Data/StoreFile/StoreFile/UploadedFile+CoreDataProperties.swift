//
//  UploadedFile+CoreDataProperties.swift
//  StoreFile
//
//  Created by Chaitanya on 17/02/26.
//
//

public import Foundation
public import CoreData


public typealias UploadedFileCoreDataPropertiesSet = NSSet

extension UploadedFile {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<UploadedFile> {
        return NSFetchRequest<UploadedFile>(entityName: "UploadedFile")
    }

    @NSManaged public var fileName: String?
    @NSManaged public var fileURL: String?
    @NSManaged public var id: UUID?
    @NSManaged public var uploadDate: Date?

}

extension UploadedFile : Identifiable {

}
