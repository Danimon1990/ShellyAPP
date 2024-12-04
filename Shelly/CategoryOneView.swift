//
//  CategoryOneView.swift
//  Shelly
//
//  Created by Daniel Moreno on 12/3/24.
//
import SwiftUI

struct CategoryOneView: View {
    @Binding var subcategories: [Subcategory] // Accepts subcategories as a binding

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                Text("Progress Notes")
                    .font(.headline)
                    .padding(.top)
                
                ForEach($subcategories) { $subcategory in
                    VStack(alignment: .leading, spacing: 10) {
                        Text(subcategory.name)
                            .font(.title3)
                            .fontWeight(.bold)
                            .padding(.vertical, 5)
                        
                        ForEach($subcategory.items) { $item in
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
                }
            }
            .padding()
        }
    }
}

// Subcategory Model
struct Subcategory: Identifiable {
    let id = UUID()
    var name: String
    var items: [ChecklistItem]
}

struct CategoryOneView_Previews: PreviewProvider {
    static var previews: some View {
        CategoryOneView(
            subcategories: .constant([
                Subcategory(name: "Emotions", items: [
                    ChecklistItem(name: "Anxiety", type: .checkbox),
                    ChecklistItem(name: "Depression", type: .checkbox),
                    ChecklistItem(name: "Write about emotions", type: .textfield)
                ]),
                Subcategory(name: "Relationships", items: [
                    ChecklistItem(name: "Family", type: .checkbox),
                    ChecklistItem(name: "Describe relationship challenges", type: .textfield)
                ])
            ])
        )
    }
}
