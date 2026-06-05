import Foundation

protocol FileExporting {
    func export() throws -> Data
}

enum ExportError: Error {
    case exportFailed
}

final class PDFExporter: FileExporting {
    func export() throws -> Data {
        print("Export PDF")
        return Data("PDF".utf8)
    }
}

final class CSVExporter: FileExporting {
    func export() throws -> Data {
        print("Export CSV")
        return Data("CSV".utf8)
    }
}

func performExport(using exporter: FileExporting) {
    do {
        let data = try exporter.export()
        print("Exported bytes: \(data.count)")
    } catch {
        print("Export failed: \(error)")
    }
}

func runLiskovSubstitutionExample() {
    print("=== Liskov Substitution Principle ===")
    performExport(using: PDFExporter())
    performExport(using: CSVExporter())
    print()
}
