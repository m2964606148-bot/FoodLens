import SwiftUI
import SwiftData

@main
struct FoodLensApp: App {
    var body: some Scene {
        WindowGroup {
            RootView()
        }
        .modelContainer(for: MealRecord.self)
    }
}
