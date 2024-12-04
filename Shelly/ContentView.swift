import SwiftUI

struct ContentView: View {
    @State private var categoryOneSubcategories: [Subcategory] = [
        Subcategory(name: "Emotions", items: [
            ChecklistItem(name: "Anxiety", type: .checkbox),
            ChecklistItem(name: "Depression", type: .checkbox),
            ChecklistItem(name: "Write about emotions", type: .textfield)
        ]),
        Subcategory(name: "Relationships", items: [
            ChecklistItem(name: "Family", type: .checkbox),
            ChecklistItem(name: "Describe relationship challenges", type: .textfield)
        ])
    ]
    @State private var categoryTwoItems: [ChecklistItem] = [
        ChecklistItem(name: "Behavioral Therapy", type: .checkbox),
        ChecklistItem(name: "Write notes on interventions", type: .textfield)
    ]
    @State private var categoryThreeItems: [ChecklistItem] = [
        ChecklistItem(name: "Assessment of symptoms", type: .checkbox),
        ChecklistItem(name: "Write about assessment", type: .textfield)
    ]
    
    @State private var selectedItems: [ChecklistItem] = []
    @State private var showConfirmationView = false

    var body: some View {
        TabView {
            CategoryOneView(subcategories: $categoryOneSubcategories)
                .tabItem {
                    Text("Progress Notes")
                }
            
            CategoryTwoView(items: $categoryTwoItems)
                .tabItem {
                    Text("Treatment Plan")
                }
            
            CategoryThreeView(items: $categoryThreeItems)
                .tabItem {
                    Text("Initial Assessment")
                }
        }
        .overlay(
            HStack(spacing: 10) {
                Button("Reset") {
                    resetAllItems()
                }
                .padding()
                .background(Color.red)
                .foregroundColor(.white)
                .cornerRadius(8)

                Button("Preview") {
                    preparePreview()
                }
                .padding()
                .background(Color.blue)
                .foregroundColor(.white)
                .cornerRadius(8)
            }
            .padding(),
            alignment: .bottomTrailing
        )
        .sheet(isPresented: $showConfirmationView) {
            ConfirmationView(selectedItems: $selectedItems, showConfirmationView: $showConfirmationView)
        }
    }
    
    private func preparePreview() {
        selectedItems = gatherSelectedItems()
        showConfirmationView = true
    }

    private func gatherSelectedItems() -> [ChecklistItem] {
        let selectedCategoryOneItems = categoryOneSubcategories.flatMap { subcategory in
            subcategory.items.filter { $0.isSelected || !$0.notes.isEmpty }
        }
        let selectedCategoryTwoItems = categoryTwoItems.filter { $0.isSelected || !$0.notes.isEmpty }
        let selectedCategoryThreeItems = categoryThreeItems.filter { $0.isSelected || !$0.notes.isEmpty }
        
        let allSelectedItems = selectedCategoryOneItems + selectedCategoryTwoItems + selectedCategoryThreeItems
        print("Selected Items: \(allSelectedItems.map { $0.name })") // Debugging log
        return allSelectedItems
    }

    private func resetAllItems() {
        // Reset Category One
        for index in categoryOneSubcategories.indices {
            for itemIndex in categoryOneSubcategories[index].items.indices {
                categoryOneSubcategories[index].items[itemIndex].isSelected = false
                categoryOneSubcategories[index].items[itemIndex].notes = ""
            }
        }
        // Reset Category Two
        for index in categoryTwoItems.indices {
            categoryTwoItems[index].isSelected = false
            categoryTwoItems[index].notes = ""
        }
        // Reset Category Three
        for index in categoryThreeItems.indices {
            categoryThreeItems[index].isSelected = false
            categoryThreeItems[index].notes = ""
        }
        print("All items have been reset.") // Debugging log
    }
}
    struct ContentView_Previews: PreviewProvider {
        static var previews: some View {
            ContentView()
        }
    }

