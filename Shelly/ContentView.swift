import SwiftUI

struct ContentView: View {
    // State variables for each category
    @State private var categoryOneSubcategories: [Subcategory] = []
    @State private var categoryTwoSubcategories: [Subcategory] = []
    @State private var categoryThreeSubcategories: [Subcategory] = []

    @State private var selectedItems: [ChecklistItem] = []
    @State private var showConfirmationView = false

    init() {
        // Assign the data to the state variables in the initializer
        _categoryOneSubcategories = State(initialValue: categoryOneSubcategoriesData)
        _categoryTwoSubcategories = State(initialValue: categoryTwoSubcategoriesData)
        _categoryThreeSubcategories = State(initialValue: categoryThreeSubcategoriesData)
    }

    var body: some View {
        TabView {
            CategoryOneView(subcategories: $categoryOneSubcategories, isTwoColumns: true)
                .tabItem {
                    Text("Progress Notes")
                }

            CategoryTwoView(subcategories: $categoryTwoSubcategories, isTwoColumns: true)
                .tabItem {
                    Text("Treatment Plan")
                }

            CategoryThreeView(subcategories: $categoryThreeSubcategories, isTwoColumns: true) // Optional two-column layout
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
                .background(Color.green)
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
            ConfirmationView(
                selectedItems: $selectedItems,
                showConfirmationView: $showConfirmationView,
                subcategories: categoryOneSubcategories + categoryTwoSubcategories + categoryThreeSubcategories // Combine all subcategories
            )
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

        let selectedCategoryTwoItems = categoryTwoSubcategories.flatMap { subcategory in
            subcategory.items.filter { $0.isSelected || !$0.notes.isEmpty }
        }

        let selectedCategoryThreeItems = categoryThreeSubcategories.flatMap { subcategory in
            subcategory.items.filter { $0.isSelected || !$0.notes.isEmpty }
        }

        let allSelectedItems = selectedCategoryOneItems + selectedCategoryTwoItems + selectedCategoryThreeItems
        print("Selected Items: \(allSelectedItems.map { $0.name })") // Debugging log
        return allSelectedItems
    }

    func resetAllItems() {
        for index in categoryOneSubcategories.indices {
            for itemIndex in categoryOneSubcategories[index].items.indices {
                categoryOneSubcategories[index].items[itemIndex].isSelected = false
                categoryOneSubcategories[index].items[itemIndex].notes = ""
            }
        }

        for subcategoryIndex in categoryTwoSubcategories.indices {
            for itemIndex in categoryTwoSubcategories[subcategoryIndex].items.indices {
                categoryTwoSubcategories[subcategoryIndex].items[itemIndex].isSelected = false
                categoryTwoSubcategories[subcategoryIndex].items[itemIndex].notes = ""
            }
        }

        for subcategoryIndex in categoryThreeSubcategories.indices {
            for itemIndex in categoryThreeSubcategories[subcategoryIndex].items.indices {
                categoryThreeSubcategories[subcategoryIndex].items[itemIndex].isSelected = false
                categoryThreeSubcategories[subcategoryIndex].items[itemIndex].notes = ""
            }
        }

        print("All items have been reset.")
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
