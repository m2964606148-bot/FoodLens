import Foundation
import UIKit
import Combine

final class RecognitionViewModel: ObservableObject {
    @Published var isRecognizing = false
    @Published var results: [RecognizedFood] = []
    @Published var selectedFood: FoodItem?
    @Published var grams: Double = 100
    @Published var errorMessage: String?

    private let recognizer: FoodRecognitionService = StubFoodRecognizer()

    func recognize(image: UIImage) async {
        isRecognizing = true
        errorMessage = nil
        results = []
        do {
            let found = try await recognizer.recognize(image: image)
            results = found
            if let first = found.first {
                select(foodID: first.matchedFoodID, name: first.name)
            }
        } catch {
            errorMessage = error.localizedDescription
        }
        isRecognizing = false
    }

    func select(foodID: String?, name: String) {
        if let foodID, let item = FoodDatabase.shared.item(id: foodID) {
            setFood(item)
        } else if let item = FoodDatabase.shared.search(name: name) {
            setFood(item)
        } else {
            selectedFood = nil
        }
    }

    func setFood(_ item: FoodItem) {
        selectedFood = item
        grams = 100
    }

    var nutrition: Nutrition {
        guard let food = selectedFood else { return .zero }
        return NutritionCalculator.nutrition(for: food, grams: grams)
    }
}
