//
//  Employee+CoreDataProperties.swift
//  CoreData_Demo
//
//  Created by Chaitanya on 16/02/26.
//
//

public import Foundation
public import CoreData


public typealias EmployeeCoreDataPropertiesSet = NSSet

extension Employee {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<Employee> {
        return NSFetchRequest<Employee>(entityName: "Employee")
    }

    @NSManaged public var name: String?
    @NSManaged public var address: String?
    @NSManaged public var email: String?
    @NSManaged public var mobile_number: String?

}

extension Employee : Identifiable {

}
