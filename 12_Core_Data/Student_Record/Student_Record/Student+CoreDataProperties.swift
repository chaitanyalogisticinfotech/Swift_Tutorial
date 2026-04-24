//
//  Student+CoreDataProperties.swift
//  Student_Record
//
//  Created by Chaitanya on 16/02/26.
//
//

public import Foundation
public import CoreData


public typealias StudentCoreDataPropertiesSet = NSSet

extension Student {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<Student> {
        return NSFetchRequest<Student>(entityName: "Student")
    }

    @NSManaged public var name: String?
    @NSManaged public var enrno: String?
    @NSManaged public var cgpa: String
    @NSManaged public var year: String?

}

extension Student : Identifiable {

}
