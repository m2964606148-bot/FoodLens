import SwiftUI
import Foundation

struct MealRowView: View {
    let record: MealRecord

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            HStack {
                Text(record.foodName)
                    .font(.headline)
                Spacer()
                Text("\(Int(record.calories.rounded())) kcal")
            }
            Text("\(String(format: "%.0f", record.grams)) g · 蛋白 \(String(format: "%.1f", record.protein)) g")
                .font(.caption)
                .foregroundStyle(.secondary)
        }
    }
}
