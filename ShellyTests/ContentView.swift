import SwiftUI

struct ContentView: View {
    // Category One: Progress Notes
    @State private var categoryOneItems = [
        // Checkboxes for session topics/themes
        ChecklistItem(name: "Alcohol Use", type: .checkbox),
        ChecklistItem(name: "Anxiety", type: .checkbox),
        ChecklistItem(name: "Childhood experiences", type: .checkbox),
        ChecklistItem(name: "Communication", type: .checkbox),
        ChecklistItem(name: "Grief/Loss", type: .checkbox),
        ChecklistItem(name: "Motivation", type: .checkbox),
        ChecklistItem(name: "Overwhelm", type: .checkbox),
        ChecklistItem(name: "Relationships (partner/spouse)", type: .checkbox),
        ChecklistItem(name: "Trauma", type: .checkbox),
        
        // Text fields for user-input notes
        ChecklistItem(name: "Describe major life changes", type: .textfield),
        ChecklistItem(name: "Notes on cultural experiences", type: .textfield),
        ChecklistItem(name: "Explain significant family conflict", type: .textfield),
        ChecklistItem(name: "Details about substance use", type: .textfield),
        ChecklistItem(name: "Other observations", type: .textfield)
    ]
    
    // Categories Two and Three remain unchanged for now
    @State private var categoryTwoItems = [
        ChecklistItem(name: "Expression of symptoms", type: .checkbox),
        ChecklistItem(name: "Expression of emotions", type: .checkbox),
        ChecklistItem(name: "Write about your emotions", type: .textfield)
    ]
    @State private var categoryThreeItems = [
        ChecklistItem(name: "Executive functioning", type: .checkbox),
        ChecklistItem(name: "Impact of history and traumatic experiences", type: .textfield)
    ]
    
    // State for showing the confirmation view
    @State private var showConfirmationView = false

    var body: some View {
        TabView {
            // First category tab: Progress Notes
            CategoryView(items: $categoryOneItems, title: "Progress Notes")
                .tabItem {
                    Text("Progress Notes")
                }
            
            // Second category tab: Interventions List
            CategoryView(items: $categoryTwoItems, title: "Treatment Plan")
                .tabItem {
                    Text("Treatment Plan")
                }
            
            // Third category tab: Assessment of Symptoms
            CategoryView(items: $categoryThreeItems, title: "Initial assessment")
                .tabItem {
                    Text("Initial assessment")
                }
        }
        .overlay(
            Button("Preview") {
                showConfirmationView = true
            }
            .padding()
            .background(Color.blue)
            .foregroundColor(.white)
            .cornerRadius(8),
            alignment: .bottomTrailing
        )
        .padding()
        .sheet(isPresented: $showConfirmationView) {
            ConfirmationView(
                selectedItems: getSelectedItems()
            )
        }
    }
    
    // Gather selected checkboxes and filled text fields
    func getSelectedItems() -> [ChecklistItem] {
        let selectedCategoryOneItems = categoryOneItems.filter { $0.isSelected || !$0.notes.isEmpty }
        let selectedCategoryTwoItems = categoryTwoItems.filter { $0.isSelected || !$0.notes.isEmpty }
        let selectedCategoryThreeItems = categoryThreeItems.filter { $0.isSelected || !$0.notes.isEmpty }
        
        return selectedCategoryOneItems + selectedCategoryTwoItems + selectedCategoryThreeItems
    }
}

// Reusable view for each category
struct CategoryView: View {
    @Binding var items: [ChecklistItem]
    var title: String
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                Text(title)
                    .font(.headline)
                    .padding(.top)
                
                // Loop through items and display based on type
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

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
