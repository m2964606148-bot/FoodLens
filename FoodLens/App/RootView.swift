import SwiftUI

struct RootView: View {
    var body: some View {
        TabView {
            MealListView()
                .tabItem { Label("记录", systemImage: "list.bullet") }
            DailySummaryView()
                .tabItem { Label("汇总", systemImage: "chart.pie") }
            CaptureView()
                .tabItem { Label("拍照", systemImage: "camera") }
        }
    }
}
