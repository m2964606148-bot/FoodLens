import SwiftUI
import SwiftData

struct MealListView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \MealRecord.date, order: .reverse) private var records: [MealRecord]

    private struct DayGroup: Identifiable {
        let day: Date
        let records: [MealRecord]
        var id: Date { day }
    }

    private var grouped: [DayGroup] {
        let groups = Dictionary(grouping: records) { Calendar.current.startOfDay(for: $0.date) }
        return groups.keys.sorted(by: >).map { day in
            DayGroup(day: day, records: groups[day] ?? [])
        }
    }

    var body: some View {
        NavigationStack {
            List {
                if records.isEmpty {
                    Text("还没有记录，去“拍照”页添加一条吧")
                        .foregroundStyle(.secondary)
                }
                ForEach(grouped) { group in
                    Section {
                        ForEach(group.records) { record in
                            MealRowView(record: record)
                        }
                        .onDelete { offsets in
                            for index in offsets {
                                modelContext.delete(group.records[index])
                            }
                            try? modelContext.save()
                        }
                    } header: {
                        HStack {
                            Text(group.day, style: .date)
                            Spacer()
                            Text("\(Int(total(group.records).calories.rounded())) kcal")
                        }
                    }
                }
            }
            .navigationTitle("饮食记录")
        }
    }

    private func total(_ records: [MealRecord]) -> Nutrition {
        records.reduce(.zero) { $0 + $1.nutrition }
    }
}
