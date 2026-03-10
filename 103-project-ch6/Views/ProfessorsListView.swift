//
//  ProfessorsListView.swift
//  103-project-ch6
//
//  Created by Tim Terrance on 3/10/26.
//

import SwiftUI

struct ProfessorsListView: View {
    @State private var professors: [Professor] = [
        Professor(firstName: "Grace", lastName: "Hopper", phoneNumber: "555-0101"),
        Professor(firstName: "Katherine", lastName: "Johnson", phoneNumber: "555-0102")
    ]
    @State private var firstName = ""
    @State private var lastName = ""
    @State private var phoneNumber = ""

    var body: some View {
        List {
            Section("Professors") {
                ForEach(professors) { professor in
                    VStack(alignment: .leading, spacing: 4) {
                        Text("\(professor.firstName) \(professor.lastName)")
                            .font(.headline)

                        Text(professor.phoneNumber)
                            .foregroundStyle(.secondary)
                    }
                    .padding(.vertical, 2)
                }
            }

            Section("Register Professor") {
                TextField("Professor's first name", text: $firstName)
                    .textFieldStyle(.roundedBorder)

                TextField("Professor's last name", text: $lastName)
                    .textFieldStyle(.roundedBorder)

                TextField("Professor's phone number", text: $phoneNumber)
                    .keyboardType(.phonePad)
                    .textFieldStyle(.roundedBorder)

                Button("Register Professor") {
                    addProfessor()
                }
                .buttonStyle(.borderedProminent)
                .frame(maxWidth: .infinity, alignment: .center)
                .disabled(isFormInvalid)
            }
        }
        .listStyle(.insetGrouped)
        .navigationTitle("Professors Directory")
        .navigationBarTitleDisplayMode(.inline)
    }

    private var isFormInvalid: Bool {
        firstName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ||
        lastName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ||
        phoneNumber.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    private func addProfessor() {
        let cleanFirstName = firstName.trimmingCharacters(in: .whitespacesAndNewlines)
        let cleanLastName = lastName.trimmingCharacters(in: .whitespacesAndNewlines)
        let cleanPhoneNumber = phoneNumber.trimmingCharacters(in: .whitespacesAndNewlines)

        guard !cleanFirstName.isEmpty, !cleanLastName.isEmpty, !cleanPhoneNumber.isEmpty else {
            return
        }

        let newProfessor = Professor(
            firstName: cleanFirstName,
            lastName: cleanLastName,
            phoneNumber: cleanPhoneNumber
        )

        professors.append(newProfessor)
        firstName = ""
        lastName = ""
        phoneNumber = ""
    }
}

#Preview("Professors Directory") {
    NavigationStack {
        ProfessorsListView()
    }
}
