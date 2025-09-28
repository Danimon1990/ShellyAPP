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
                    let summaryText = generateSummaryText()
                    saveTextAsPDF(summaryText: summaryText)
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
                    Alert(title: Text("Saved"), message: Text("PDF saved successfully!"), dismissButton: .default(Text("OK")))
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
            let itemsInSubcategory = subcategory.items.filter { $0.isSelected || !$0.notes.isEmpty }
            if !itemsInSubcategory.isEmpty {
                summaryText += "\n\(subcategory.name):\n" // Add subcategory name
                for item in itemsInSubcategory {
                    summaryText += "• \(item.name)\n"
                    if !item.notes.isEmpty {
                        summaryText += " \(item.notes)\n"
                    }
                }
                summaryText += "\n" // Add spacing between subcategories
            }
        }
        
        pasteboard.clearContents()
        pasteboard.setString(summaryText, forType: .string)
        print("Copied to clipboard:\n\(summaryText)")
    }
    private func generateSummaryText() -> String {
        var summaryText = ""
            for subcategory in subcategories {
                let selectedItems = subcategory.items.filter { $0.isSelected || !$0.notes.isEmpty }
                if !selectedItems.isEmpty {
                    // Add subcategory name in bold
                    summaryText += "**\(subcategory.name)**\n"
                    for item in selectedItems {
                        summaryText += "• \(item.name)\n"
                        if !item.notes.isEmpty {
                            summaryText += "  Notes: \(item.notes)\n"
                        }
                    }
                    summaryText += "\n" // Add spacing after each subcategory
                }
            }
        return summaryText
    }
    private func saveTextAsPDF(summaryText: String) {
        let pageWidth: CGFloat = 612.0 // Standard letter size width
        let pageHeight: CGFloat = 792.0 // Standard letter size height
        var pageRect = CGRect(x: 0, y: 0, width: pageWidth, height: pageHeight)

        // Create a mutable data object to store the PDF
        let pdfData = NSMutableData()

        // Create a PDF context
        guard let pdfConsumer = CGDataConsumer(data: pdfData as CFMutableData),
              let pdfContext = CGContext(consumer: pdfConsumer, mediaBox: &pageRect, nil) else {
            print("Failed to create PDF context.")
            return
        }

        // Start a new PDF page
        pdfContext.beginPDFPage(nil)
        let textStartX: CGFloat = 20
        var currentY: CGFloat = pageHeight - 40

        // Define font attributes
        let regularFont = NSFont.systemFont(ofSize: 12)

        // Split the summary text into lines
        let lines = summaryText.components(separatedBy: "\n")
        for line in lines {
            // If the text exceeds the page height, create a new page
            if currentY < 40 {
                pdfContext.endPDFPage()
                pdfContext.beginPDFPage(nil)
                currentY = pageHeight - 40
            }

            let lineText = line as NSString
            lineText.draw(at: CGPoint(x: textStartX, y: currentY), withAttributes: [.font: regularFont])
            currentY -= 20
        }

        // End the PDF page and close the context
        pdfContext.endPDFPage()
        pdfContext.closePDF()

        // Save the PDF to the Desktop
        let desktopURL = FileManager.default.urls(for: .desktopDirectory, in: .userDomainMask).first!
        let fileURL = desktopURL.appendingPathComponent("SessionSummary.pdf")

        do {
            try pdfData.write(to: fileURL)
            print("PDF saved successfully to: \(fileURL.path)")
            showSaveConfirmation = true
        } catch {
            print("Failed to save the PDF: \(error)")
        }
    }
}
