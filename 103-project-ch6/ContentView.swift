//
//  ContentView.swift
//  103-project-ch6
//
//  Created by Timothy Terrance on 3/2/26.
//

import SwiftUI

struct ContentView: View {
    private let studentNames: [String] = ["Alice", "Bob", "Carla", "David", "Elena"]

    private let gradesByStudent: [String: [Double]] = [
        "Alice": [85, 90, 78],
        "Bob": [92, 88, 95],
        "Carla": [76, 81, 79],
        "David": [100, 94, 98],
        "Elena": [89, 87, 91]
    ]

    private func average(for grades: [Double]) -> Double {
        var total = 0.0
        for grade in grades {
            total += grade
        }
        return total / Double(grades.count)
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text("Student Record Summary")
                    .font(.title2)
                    .bold()

                ForEach(studentNames, id: \.self) { student in
                    let grades = gradesByStudent[student] ?? []
                    let averageValue = grades.isEmpty ? 0.0 : average(for: grades)
                    let formattedAverage = String(format: "%.2f", averageValue)

                    VStack(alignment: .leading, spacing: 6) {
                        Text("Student: \(student)")
                            .font(.headline)
                        Text("Grades: \(grades)")
                        Text("Average: \(formattedAverage)")
                        Text("Student \(student): Average grade = \(formattedAverage).")
                            .foregroundStyle(.secondary)
                    }
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color(.systemGray6))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                }
            }
            .padding()
        }
    }
}

#Preview {
    ContentView()
}
