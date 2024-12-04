//
//  CategoryTwoView.swift
//  Shelly
//
//  Created by Daniel Moreno on 12/3/24.
//
import SwiftUI

struct CategoryTwoView: View {
    @Binding var items: [ChecklistItem] // Accept items as a binding

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                Text("Treatment Plan")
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

struct CategoryTwoView_Previews: PreviewProvider {
    static var previews: some View {
        CategoryTwoView(
            items: .constant([
                ChecklistItem(name: "Behavioral Therapy", type: .checkbox),
                ChecklistItem(name: "Cognitive Therapy", type: .checkbox),
                ChecklistItem(name: "Write notes on interventions", type: .textfield)
            ])
        )
    }
}
