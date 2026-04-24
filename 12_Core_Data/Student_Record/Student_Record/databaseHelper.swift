//
//  databaseHelper.swift
//  Student_Record
//
//  Created by Chaitanya on 16/02/26.
//

import Foundation
import CoreData
import UIKit

class databaseHelper {
    
    static var ShareInstance = databaseHelper()
    
    let context = (UIApplication.shared.delegate as? AppDelegate)?.persistentContainer.viewContext
    
    func save(name: String, enrno: String, cgpa: String, year: String) {
        
        guard let context = context else {
            print("Context not found")
            return
        }
        
        let Student = Student(context: context)
        
        Student.name = name
        Student.enrno = enrno
        Student.cgpa = cgpa
        Student.year = year
        
        do {
            try context.save()
            print("Data saved successfully")
        } catch {
            print("Failed to save data:", error.localizedDescription)
        }
    }
    
    func fetchData() -> [Student] {
        
        guard let context = context else { return [] }
        
        var student: [Student] = []
        
        let fetchRequest = Student.fetchRequest()
        
        do {
            student = try context.fetch(fetchRequest)
        } catch {
            print("Failed to fetch data")
        }
        print(type(of: student))
        
        return student
    }
    
    func update(Student: Student,
                name: String,
                enrno: String,
                cgpa: String,
                year: String) {
        
        guard let context = context else { return }
        
        Student.name = name
        Student.enrno = enrno
        Student.cgpa = cgpa
        Student.year = year
        
        do {
            try context.save()
            print("Data Updated")
        } catch {
            print("Update Failed")
        }
    }

    func delete(Student: Student) {
        
        guard let context = context else { return }
        
        context.delete(Student)
        
        do {
            try context.save()
            print("Data Deleted")
        } catch {
            print("Delete Failed")
        }
    }
}
