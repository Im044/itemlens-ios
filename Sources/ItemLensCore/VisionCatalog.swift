import Foundation

public struct ScannedItem: Equatable, Codable, Sendable {
    public let label: String
    public let confidence: Double
    public let category: String

    public init(label: String, confidence: Double, category: String) {
        self.label = label
        self.confidence = confidence
        self.category = category
    }
}

public struct VisionCatalog {
    public static func classify(observations: [(String, Double)], threshold: Double = 0.65) -> [ScannedItem] {
        observations
            .filter { $0.1 >= threshold }
            .sorted { $0.1 > $1.1 }
            .map { label, score in
                let lower = label.lowercased()
                let category = lower.contains("laptop") || lower.contains("keyboard") ? "IT Asset" : "General"
                return ScannedItem(label: label, confidence: score, category: category)
            }
    }
}
