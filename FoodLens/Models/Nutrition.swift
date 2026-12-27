import Foundation

struct Nutrition: Codable, Hashable {
    var calories: Double
    var protein: Double
    var fat: Double
    var carbs: Double

    static let zero = Nutrition(calories: 0, protein: 0, fat: 0, carbs: 0)

    static func + (lhs: Nutrition, rhs: Nutrition) -> Nutrition {
        Nutrition(
            calories: lhs.calories + rhs.calories,
            protein: lhs.protein + rhs.protein,
            fat: lhs.fat + rhs.fat,
            carbs: lhs.carbs + rhs.carbs
        )
    }

    func scaled(byGrams grams: Double) -> Nutrition {
        let factor = grams / 100.0
        return Nutrition(
            calories: calories * factor,
            protein: protein * factor,
            fat: fat * factor,
            carbs: carbs * factor
        )
    }
}
