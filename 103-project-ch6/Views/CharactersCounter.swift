//
//  CharactersCounter.swift
//  103-project-ch6
//
//  Created by Timothy Terrance on 3/7/26.
//

import SwiftUI

struct CharactersCounterView: View {
    @State private var message: String = ""
    @State private var isBlueText: Bool = false

    var body: some View {
        
        VStack(spacing: 20) {
        
            Text("Characters Counter")
                .font(.largeTitle)
                .foregroundStyle(isBlueText ? .blue : .black)
        
            VStack {

                TextField("Type a message...", text: $message)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .padding()

                Text("You typed \(message.count) characters")
                    .font(.body)
                
            }
            
            Divider()
            
            Toggle("Change Title to Blue", isOn: $isBlueText)
        }
        .padding()
    }
}

struct CharactersCounterView_Previews: PreviewProvider {
    static var previews: some View {
        CharactersCounterView()
    }
}
