//
//  ShoppingListView.swift
//  103-project-ch6
//
//  Created by Timothy Terrance on 3/7/26.
//

import SwiftUI

struct ShoppingListView: View {
    @State private var shoppingList: [String] = ["Eggs", "Bananas"]
    @State private var item: String = ""

    var body: some View {
        NavigationStack {
            VStack {
                List(shoppingList, id: \.self) { listItem in
                    Text(listItem)
                }

                HStack {
                    TextField("Add a new shopping item...", text: $item)
                        .textFieldStyle(.roundedBorder)

                    Button {
                        addItem()
                    } label: {
                        Image(systemName: "arrowshape.up.circle.fill")
                            .font(.largeTitle)
                    }
                    .disabled(item.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                }
            }
            .padding()
            .navigationTitle("Shopping List")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        shoppingList.removeAll()
                    } label: {
                        Image(systemName: "trash.circle")
                    }
                }
            }
        }
    }

    private func addItem() {
        let cleanItem = item.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !cleanItem.isEmpty else { return }
        shoppingList.append(cleanItem)
        item = ""
    }
}

#if swift(>=5.9)
#Preview {
    ShoppingListView()
}
#else
struct ShoppingListView_Previews: PreviewProvider {
    static var previews: some View {
        ShoppingListView()
    }
}
#endif
