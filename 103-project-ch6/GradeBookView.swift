//
//  GradeBookView.swift
//  103-project-ch6
//
//  Created by Timothy Terrance on 3/7/26.
//

import SwiftUI

struct StudentRecord: Identifiable {
    let id = UUID()
    var name: String
    var grades: [Int]

    var averageGrade: Double {
        guard !grades.isEmpty else { return 0.0 }
        return Double(grades.reduce(0, +)) / Double(grades.count)
    }
}

struct GradeBookView: View {
    @State private var students: [StudentRecord] = [
        StudentRecord(name: "Alice", grades: [90, 95, 100]),
        StudentRecord(name: "Bob", grades: [84, 88, 92]),
        StudentRecord(name: "Charlie", grades: [70, 75, 80])
    ]
    @State private var sortAscending = false
    @State private var newStudentName = ""
    @State private var newStudentGrade = ""

    private var courseAverage: Double {
        guard !students.isEmpty else { return 0.0 }
        let total = students.reduce(0.0) { $0 + $1.averageGrade }
        return total / Double(students.count)
    }

    private var sortedStudentIndices: [Int] {
        students.indices.sorted { lhs, rhs in
            let leftAverage = students[lhs].averageGrade
            let rightAverage = students[rhs].averageGrade
            return sortAscending ? leftAverage < rightAverage : leftAverage > rightAverage
        }
    }

    var body: some View {
        VStack(spacing: 12) {
            VStack(spacing: 8) {
                Text("Student Grades")
                    .font(.title2)
                    .foregroundStyle(.blue)

                Text("Average Grade: \(courseAverage, specifier: "%.2f")")
                    .font(.headline)
                    .foregroundStyle(.secondary)
            }
            .frame(maxWidth: .infinity)
            .padding()
            .background(Color(.systemGray6))
            .clipShape(RoundedRectangle(cornerRadius: 12))

            Button {
                sortAscending.toggle()
            } label: {
                Label(sortAscending ? "Sort: Ascending" : "Sort: Descending", systemImage: "arrow.up.arrow.down.circle")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)

            List {
                ForEach(sortedStudentIndices, id: \.self) { index in
                    StudentRow(student: $students[index])
                }
            }
            .listStyle(.plain)

            HStack {
                TextField("Student Name", text: $newStudentName)
                    .textFieldStyle(.roundedBorder)

                TextField("Grade", text: $newStudentGrade)
                    .keyboardType(.numberPad)
                    .textFieldStyle(.roundedBorder)
                    .frame(width: 90)

                Button {
                    addStudent()
                } label: {
                    Image(systemName: "plus.circle.fill")
                        .font(.largeTitle)
                }
                .disabled(newStudentName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
            }
        }
        .padding()
        .navigationTitle("GradeBook")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func addStudent() {
        let cleanName = newStudentName.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !cleanName.isEmpty else { return }

        let parsedGrade = Int(newStudentGrade) ?? 0
        let clampedGrade = min(max(parsedGrade, 0), 100)

        students.append(StudentRecord(name: cleanName, grades: [clampedGrade]))
        newStudentName = ""
        newStudentGrade = ""
    }
}

private struct StudentRow: View {
    @Binding var student: StudentRecord

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("\(student.name) - \(student.averageGrade, specifier: "%.2f")")
                .font(.headline)

            ForEach(student.grades.indices, id: \.self) { index in
                Stepper(value: $student.grades[index], in: 0...100) {
                    Text("Grade \(index + 1): \(student.grades[index])")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
            }
        }
        .padding(.vertical, 4)
    }
}

#if swift(>=5.9)
#Preview {
    NavigationStack {
        GradeBookView()
    }
}
#else
struct GradeBookView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationStack {
            GradeBookView()
        }
    }
}
#endif
