import UIKit

class Student {
    let name: String
    let age: Int
    let grades: [Int]

    init(name: String, age: Int, grades: [Int]) {
        self.name = name
        self.age = age
        self.grades = grades
    }

    func averageGrade() -> Double {
        guard !grades.isEmpty else { return 0.0 }
        let total = grades.reduce(0, +)
        return Double(total) / Double(grades.count)
    }

    func isPassing() -> Bool {
        return averageGrade() >= 60.0
    }
}

let students = [
    Student(name: "Alice", age: 20, grades: [82, 85, 86]),
    Student(name: "Bob", age: 22, grades: [95, 89, 91]),
    Student(name: "Charlie", age: 19, grades: [78, 92, 84])
]

for student in students {
    let average = student.averageGrade()
    let status = student.isPassing() ? "Passing" : "Failing"

    print("Student: \(student.name)")
    print(String(format: "Average: %.2f", average))
    print("Status: \(status)")
    print("")
}

let courseAverage = students.reduce(0.0) { $0 + $1.averageGrade() } / Double(students.count)
print(String(format: "Course Average: %.2f", courseAverage))
