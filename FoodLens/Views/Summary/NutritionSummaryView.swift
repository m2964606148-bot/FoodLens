import SwiftUI
import Foundation

struct NutritionSummaryView: View {
    let nutrition: Nutrition

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("\(Int(nutrition.calories.rounded())) kcal")
                .font(.title2)
                .bold()
            HStack(spacing: 16) {
                macro("蛋白质", nutrition.protein)
                macro("脂肪", nutrition.fat)
                macro("碳水", nutrition.carbs)
            }
        }
        .padding(.vertical, 4)
    }

    private func macro(_ title: String, _ value: Double) -> some View {
        VStack(spacing: 2) {
            Text(title)
                .font(.caption)
                .foregroundStyle(.secondary)
            Text(String(format: "%.1f g", value))
                .font(.subheadline)
        }
    }
}
