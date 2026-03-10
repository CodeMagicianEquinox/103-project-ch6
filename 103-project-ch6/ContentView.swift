//
//  ContentView.swift
//  103-project-ch6
//
//  Created by Timothy Terrance on 3/2/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            List {
                NavigationLink("Open Characters Counter") {
                    CharactersCounterView()
                }
                NavigationLink("Open Shopping List") {
                    ShoppingListView()
                }
                NavigationLink("Open GradeBook") {
                    GradeBookView()
                }
                NavigationLink("Open Professors Directory") {
                    ProfessorsListView()
                }
            }
            .navigationTitle("Chapter 6")
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
