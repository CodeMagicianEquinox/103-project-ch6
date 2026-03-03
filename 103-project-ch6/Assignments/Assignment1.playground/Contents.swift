import UIKit

let studentNames: [String] = ["Tim", "Reggie", "Jeff", "Sam", "Mark"]

let gradesByStudent: [String: [Double]] = [
    "Tim": [85, 90, 78],
    "Reggie": [92, 88, 95],
    "Jeff": [76, 81, 79],
    "Sam": [100, 94, 98],
    "Mark": [89, 87, 91]
]

print("Student Record Summary:")

for student in studentNames {
    guard let grades = gradesByStudent[student], !grades.isEmpty else {
        print("\nStudent: \(student)")
        print("Grades: []")
        print("Average: N/A")
        continue
    }
    
    var total = 0.0
    for grade in grades { // nested loop for average calculation
        total += grade
    }
    
    let average = total / Double(grades.count)
    let formattedAverage = String(format: "%.2f", average)
    
    print("\nStudent: \(student)")
    print("Grades: \(grades)")
    print("Average: \(formattedAverage)")
    print("Student \(student): Average grade = \(formattedAverage).")
}
