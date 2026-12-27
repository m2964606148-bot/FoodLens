import SwiftUI
import UIKit
import Foundation

struct RecognitionResultView: View {
    let image: UIImage
    @ObservedObject var vm: RecognitionViewModel
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss

    private var selectableFoods: [FoodItem] {
        FoodDatabase.shared.items
    }

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    Image(uiImage: image)
                        .resizable()
                        .scaledToFit()
                        .frame(maxHeight: 200)
                }

                Section("识别结果") {
                    if vm.results.isEmpty {
                        Text("没有识别结果")
                            .foregroundStyle(.secondary)
                    } else {
                        ForEach(vm.results) { result in
                            Button {
                                vm.select(foodID: result.matchedFoodID, name: result.name)
                            } label: {
                                HStack {
                                    Text(result.name)
                                    Spacer()
                                    Text(String(format: "%.0f%%", result.confidence * 100))
                                        .foregroundStyle(.secondary)
                                }
                            }
                        }
                    }
                }

                Section("食物") {
                    Picker("食物", selection: Binding(
                        get: { vm.selectedFood?.id ?? "" },
                        set: { id in
                            if let item = FoodDatabase.shared.item(id: id) {
                                vm.setFood(item)
                            }
                        }
                    )) {
                        Text("请选择").tag("")
                        ForEach(selectableFoods) { item in
                            Text(item.name).tag(item.id)
                        }
                    }
                }

                Section("份量") {
                    TextField("克数", value: $vm.grams, format: .number)
                        .keyboardType(.decimalPad)
                    Text("每 100g：\(Int(vm.selectedFood?.per100g.calories.rounded() ?? 0)) kcal")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }

                Section("营养估算") {
                    NutritionSummaryView(nutrition: vm.nutrition)
                    Text("数据来源：\(vm.selectedFood?.source ?? "估算")")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
            .navigationTitle("识别结果")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("关闭") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("保存") { save() }
                        .disabled(vm.selectedFood == nil)
                }
            }
        }
    }

    private func save() {
        guard let food = vm.selectedFood else { return }
        let record = MealRecord(
            foodName: food.name,
            grams: vm.grams,
            nutrition: vm.nutrition,
            source: food.source
        )
        modelContext.insert(record)
        try? modelContext.save()
        dismiss()
    }
}
