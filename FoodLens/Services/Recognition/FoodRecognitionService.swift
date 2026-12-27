import Foundation
import UIKit

struct RecognizedFood: Identifiable, Hashable {
    let id = UUID()
    let name: String
    let confidence: Double
    let matchedFoodID: String?
}

protocol FoodRecognitionService {
    func recognize(image: UIImage) async throws -> [RecognizedFood]
}

enum RecognitionError: LocalizedError {
    case noResult

    var errorDescription: String? {
        switch self {
        case .noResult:
            return "未识别到食物"
        }
    }
}
