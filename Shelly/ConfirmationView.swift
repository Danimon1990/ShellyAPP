import SwiftUI
import PDFKit

struct ConfirmationView: View {
    @Binding var selectedItems: [ChecklistItem]
    @Binding var showConfirmationView: Bool
    @State private var showSaveConfirmation = false

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("Selected Items Summary")
                .font(.title)
                .padding(.top)
            
            ScrollView {
                ForEach(selectedItems) { item in
                    VStack(alignment: .leading, spacing: 5) {
                        if item.type == .checkbox && item.isSelected {
                            Text("• \(item.name)")
                        }
                        
                        if item.type == .textfield && !item.notes.isEmpty {
                            Text(item.name)
                                .font(.subheadline)
                                .foregroundColor(.gray)
                            Text(item.notes)
                                .padding()
                                .border(Color.gray)
                                .frame(maxHeight: 100)
                        }
                    }
                    .padding(.bottom)
                }
            }
            
            HStack {
                Button("Copy") {
                    copyTextToClipboard()
                }
                .padding()
                
                Button("Save") {
                    saveAsPDF()
                    showSaveConfirmation = true
                }
                .padding()
                
                Button("Cancel") {
                    showConfirmationView = false // Close the ConfirmationView
                }
                .padding()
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
        for item in selectedItems {
            summaryText += "• \(item.name)\n"
            if !item.notes.isEmpty {
                summaryText += "Notes:\n\(item.notes)\n\n"
            }
        }
        pasteboard.clearContents()
        pasteboard.setString(summaryText, forType: .string)
    }
    
    func saveAsPDF() {
        // PDF generation code
    }
}

struct ConfirmationView_Previews: PreviewProvider {
    static var previews: some View {
        ConfirmationView(
            selectedItems: .constant([
                ChecklistItem(name: "Anxiety", isSelected: true, type: .checkbox),
                ChecklistItem(name: "Write about emotions", notes: "Feeling anxious.", type: .textfield)
            ]),
            showConfirmationView: .constant(true)
        )
    }
}
