import SwiftUI
import SwiftData

struct DailySummaryView: View {
    @Query(sort: \MealRecord.date, order: .reverse) private var records: [MealRecord]

    private struct DayTotal: Identifiable {
        let day: Date
        let nutrition: Nutrition
        var id: Date { day }
    }

    private var today: [MealRecord] {
        records.filter { Calendar.current.isDateInToday($0.date) }
    }

    private var todayNutrition: Nutrition {
        today.reduce(.zero) { $0 + $1.nutrition }
    }

    private var days: [DayTotal] {
        let grouped = Dictionary(grouping: records) { Calendar.current.startOfDay(for: $0.date) }
        return grouped.keys.sorted(by: >).prefix(7).map { day in
            let list = grouped[day] ?? []
            return DayTotal(day: day, nutrition: list.reduce(.zero) { $0 + $1.nutrition })
        }
    }

    var body: some View {
        NavigationStack {
            List {
                Section("今日总计") {
                    NutritionSummaryView(nutrition: todayNutrition)
                }
                Section("最近记录") {
                    if days.isEmpty {
                        Text("还没有记录")
                            .foregroundStyle(.secondary)
                    } else {
                        ForEach(days) { item in
                            HStack {
                                Text(item.day, style: .date)
                                Spacer()
                                Text("\(Int(item.nutrition.calories.rounded())) kcal")
                            }
                        }
                    }
                }
            }
            .navigationTitle("每日汇总")
        }
    }
}
