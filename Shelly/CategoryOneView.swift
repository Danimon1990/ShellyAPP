//
//  CategoryOneView.swift
//  Shelly
//
//  Created by Daniel Moreno on 12/3/24.
//
import SwiftUI

struct CategoryOneView: View {
    @Binding var subcategories: [Subcategory] // Accepts subcategories as a binding
    var isTwoColumns: Bool = false // Determines whether to use two-column layout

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

                        if isTwoColumns {
                            // Two-column layout using LazyVGrid
                            LazyVGrid(columns: [GridItem(.flexible(), alignment: .leading), GridItem(.flexible(), alignment: .leading)], spacing: 20) {
                                ForEach($subcategory.items) { $item in
                                    VStack(alignment: .leading, spacing: 5) {
                                        if item.type == .checkbox {
                                            Toggle(isOn: $item.isSelected) {
                                                Text(item.name)
                                            }
                                            .toggleStyle(CheckboxToggleStyle())
                                        } else if item.type == .textfield {
                                            Text(item.name)
                                                .font(.subheadline)
                                            TextEditor(text: $item.notes)
                                                .font(.system(size: 18))
                                                .frame(height: 60) // Adjust height for smaller text editors
                                                .border(Color.gray)
                                        }
                                    }
                                    .padding(.vertical, 5)
                                }
                            }
                        } else {
                            // Single-column layout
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

