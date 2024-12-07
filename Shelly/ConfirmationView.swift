import SwiftUI
import PDFKit

struct ConfirmationView: View {
    @Binding var selectedItems: [ChecklistItem]
    @Binding var showConfirmationView: Bool
    var subcategories: [Subcategory] // Pass subcategories to include grouping
    @State private var showSaveConfirmation = false

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("Selected Items Summary")
                .font(.title)
                .padding(.top)

            ScrollView {
                ForEach(subcategories) { subcategory in
                    // Filter to only include selected items or those with notes
                    let itemsInSubcategory = subcategory.items.filter { $0.isSelected || !$0.notes.isEmpty }
                    if !itemsInSubcategory.isEmpty {
                        VStack(alignment: .leading, spacing: 10) {
                            Text(subcategory.name)
                                .font(.headline)
                                .padding(.bottom, 5)
                            ForEach(itemsInSubcategory) { item in
                                VStack(alignment: .leading, spacing: 5) {
                                    if item.isSelected {
                                        Text("• \(item.name)")
                                    }
                                    if !item.notes.isEmpty {
                                        Text("  Notes: \(item.notes)")
                                    }
                                }
                            }
                        }
                        .padding(.bottom, 10)
                    }
                }
            }

            HStack {
                Button("Copy") {
                    copyTextToClipboard()
                }
                .padding()
                .background(Color.blue)
                .foregroundColor(.white)
                .cornerRadius(8)

                Button("Save") {
                    saveAsPDF()
                    showSaveConfirmation = true
                }
                .padding()
                .background(Color.green)
                .foregroundColor(.white)
                .cornerRadius(8)

                Button("Cancel") {
                    showConfirmationView = false // Close the ConfirmationView
                }
                .padding()
                .background(Color.red)
                .foregroundColor(.white)
                .cornerRadius(8)
                .alert(isPresented: $showSaveConfirmation) {
                    Alert(title: Text("Saved"), message: Text("PDF saved to your Documents folder."), dismissButton: .default(Text("OK")))
                }
            }

            Spacer()
        }
        .padding()
    }

    func copyTextToClipboard() {
        let pasteboard = NSPasteboard.general
        var summaryText = ""

        for subcategory in subcategories {
            // Filter to only include selected items or those with notes
            let itemsInSubcategory = subcategory.items.filter { $0.isSelected || !$0.notes.isEmpty }
            if !itemsInSubcategory.isEmpty {
                summaryText += "\(subcategory.name):\n" // Add subcategory name
                for item in itemsInSubcategory {
                    summaryText += "• \(item.name)\n"
                    if !item.notes.isEmpty {
                        summaryText += "  Notes: \(item.notes)\n"
                    }
                }
                summaryText += "\n" // Add spacing between subcategories
            }
        }

        pasteboard.clearContents()
        pasteboard.setString(summaryText, forType: .string)
        print("Copied to clipboard:\n\(summaryText)")
    }

    func saveAsPDF() {
        // Add PDF generation logic here
    }
}
