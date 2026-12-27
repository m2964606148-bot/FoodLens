import UIKit

struct StubFoodRecognizer: FoodRecognitionService {
    func recognize(image: UIImage) async throws -> [RecognizedFood] {
        [RecognizedFood(name: "米饭", confidence: 1.0, matchedFoodID: "cn_rice_cooked")]
    }
}
