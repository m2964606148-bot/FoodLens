import Foundation
import SwiftData

@Model
final class MealRecord {
    var date: Date
    var foodName: String
    var grams: Double
    var calories: Double
    var protein: Double
    var fat: Double
    var carbs: Double
    var source: String

    init(
        date: Date = .now,
        foodName: String,
        grams: Double,
        nutrition: Nutrition,
        source: String
    ) {
        self.date = date
        self.foodName = foodName
        self.grams = grams
        self.calories = nutrition.calories
        self.protein = nutrition.protein
        self.fat = nutrition.fat
        self.carbs = nutrition.carbs
        self.source = source
    }

    var nutrition: Nutrition {
        Nutrition(calories: calories, protein: protein, fat: fat, carbs: carbs)
    }
}
