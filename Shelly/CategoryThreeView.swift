//
//  CategoryThreeView.swift
//  Shelly
//
//  Created by Daniel Moreno on 12/3/24.
//

import SwiftUI

struct CategoryThreeView: View {
    @Binding var items: [ChecklistItem] // Accept items as a binding

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                Text("Initial Assessment")
                    .font(.headline)
                    .padding(.top)
                
                ForEach($items) { $item in
                    if item.type == .checkbox {
                        Toggle(isOn: $item.isSelected) {
                            Text(item.name)
                        }
                        .toggleStyle(CheckboxToggleStyle())
                    } else if item.type == .textfield {
                        VStack(alignment: .leading) {
                            Text(item.name)
                                .font(.subheadline)
                            TextEditor(text: $item.notes)
                                .frame(height: 100)
                                .border(Color.gray)
                                .padding(.bottom)
                        }
                    }
                }
            }
            .padding()
        }
    }
}

struct CategoryThreeView_Previews: PreviewProvider {
    static var previews: some View {
        CategoryThreeView(
            items: .constant([
                ChecklistItem(name: "Assessment of symptoms", type: .checkbox),
                ChecklistItem(name: "Write about assessment", type: .textfield)
            ])
        )
    }
}
