import Foundation

struct FoodItem: Codable, Identifiable, Hashable {
    let id: String
    let name: String
    let aliases: [String]
    let per100g: Nutrition
    let source: String
}
