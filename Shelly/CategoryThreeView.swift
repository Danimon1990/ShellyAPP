import SwiftUI

struct CategoryThreeView: View {
    @Binding var subcategories: [Subcategory] // Accept subcategories as a binding
    var isTwoColumns: Bool = false // Determines whether to use two-column layout

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                Text("Initial Assessment")
                    .font(.headline)
                    .padding(.top)

                ForEach($subcategories) { $subcategory in
                    VStack(alignment: .leading, spacing: 10) {
                        Text(subcategory.name)
                            .font(.title3)
                            .fontWeight(.bold)
                            .padding(.vertical, 5)

                        if subcategory.name == "Contact Information" { // Apply horizontal layout for specific subcategory
                            // Define a grid with two rows for better spacing
                            LazyHGrid(rows: [GridItem(.flexible()), GridItem(.flexible())], spacing: 20) {
                                ForEach($subcategory.items) { $item in
                                    VStack(alignment: .leading, spacing: 5) {
                                        Text(item.name)
                                            .font(.subheadline)
                                            .bold()
                                        TextField("", text: $item.notes)
                                            .font(.system(size: 18)) // Larger font for accessibility
                                            .frame(height: 40) // Standard height
                                            .textFieldStyle(RoundedBorderTextFieldStyle())
                                    }
                                    .frame(maxWidth: 200) // Adjust width for each field
                                }
                            }
                        } else if isTwoColumns {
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
                                            .font(.system(size: 18))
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
