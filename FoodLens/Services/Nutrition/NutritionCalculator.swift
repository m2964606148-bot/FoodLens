import Foundation

enum NutritionCalculator {
    static func nutrition(for item: FoodItem, grams: Double) -> Nutrition {
        item.per100g.scaled(byGrams: max(0, grams))
    }
}
