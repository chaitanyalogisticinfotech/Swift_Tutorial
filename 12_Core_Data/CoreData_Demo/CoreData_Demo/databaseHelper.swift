//
//  databaseHelper.swift
//  CoreData_Demo
//
//  Created by Chaitanya on 16/02/26.
//

import Foundation
import CoreData
import UIKit

class databaseHelper{
    
    static var ShareInstance = databaseHelper()
    
    let context = (UIApplication.shared.delegate as? AppDelegate)?.persistentContainer.viewContext
    
    func save(name: String, email: String, mobile: String, address: String) {
        
        guard let context = context else {
            print("Context not found")
            return
        }
        
        let employee = Employee(context: context)
        
        employee.name = name
        employee.email = email
        employee.mobile_number = mobile
        employee.address = address
        
        do {
            try context.save()
            print("Data saved successfully")
        } catch {
            print("Failed to save data:", error.localizedDescription)
        }
    }
    
    func fetchData() -> [Employee] {
        
        guard let context = context else { return [] }
        
        var employees: [Employee] = []
        
        let fetchRequest = Employee.fetchRequest()
        
        do {
            employees = try context.fetch(fetchRequest)
        } catch {
            print("Failed to fetch data")
        }
        print(type(of: employees))
        return employees
    }
    
    func update(employee: Employee,
                name: String,
                email: String,
                mobile: String,
                address: String) {
        
        guard let context = context else { return }
        
        employee.name = name
        employee.email = email
        employee.mobile_number = mobile
        employee.address = address
        
        do {
            try context.save()
            print("Data Updated")
        } catch {
            print("Update Failed")
        }
    }

    func delete(employee: Employee) {
        
        guard let context = context else { return }
        
        context.delete(employee)
        
        do {
            try context.save()
            print("Data Deleted")
        } catch {
            print("Delete Failed")
        }
    }

    
}
