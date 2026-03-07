//
//  CharactersCounter.swift
//  103-project-ch6
//
//  Created by Timothy Terrance on 3/7/26.
//

import SwiftUI

struct CharactersCounterView: View {
    @State private var message: String = ""
    @State private var isBlueText = true

    var body: some View {
        VStack(spacing: 20) {
            Text("Characters Counter")
                .font(.largeTitle)
                .foregroundColor(.blue)

            TextField("Type a message...", text: $message)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .padding(.horizontal)

            Text("You typed \(message.count) characters")
                .font(.body)

            VStack {
                Toggle("Blue Text Mode", isOn: $isBlueText)
                    .padding(.horizontal)
                    .tint(.green)
            
            }
        }
        .padding()
    }
}

#if swift(>=5.9)
#Preview {
    CharactersCounterView()
}
#else
struct CharactersCounterView_Previews: PreviewProvider {
    static var previews: some View {
        CharactersCounterView()
    }
}
#endif
