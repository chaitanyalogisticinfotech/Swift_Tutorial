//
//  UploadFile+CoreDataProperties.swift
//  FileUpload_With_progress
//
//  Created by Chaitanya on 17/02/26.
//
//

public import Foundation
public import CoreData


public typealias UploadFileCoreDataPropertiesSet = NSSet

extension UploadFile {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<UploadFile> {
        return NSFetchRequest<UploadFile>(entityName: "UploadFile")
    }

    @NSManaged public var id: UUID?
    @NSManaged public var fileName: String?
    @NSManaged public var fileURL: String?
    @NSManaged public var uploadDate: Date?

}

extension UploadFile : Identifiable {

}
