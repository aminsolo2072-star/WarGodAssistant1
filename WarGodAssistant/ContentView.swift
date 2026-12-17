import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            TacticalMapView()
                .tabItem { Label("地图", systemImage: "map.fill") }
            WeaponLibraryView()
                .tabItem { Label("枪械", systemImage: "scope") }
            SensitivityView()
                .tabItem { Label("灵敏度", systemImage: "slider.horizontal.3") }
            StatsView()
                .tabItem { Label("战绩", systemImage: "chart.bar.fill") }
        }
        .tint(Color.mint)
    }
}

enum AppTheme {
    static let background = Color(red: 0.045, green: 0.065, blue: 0.075)
    static let panel = Color(red: 0.09, green: 0.12, blue: 0.13)
    static let accent = Color.mint
}

struct Panel<Content: View>: View {
    @ViewBuilder var content: Content
    var body: some View {
        VStack(alignment: .leading, spacing: 12) { content }
            .padding()
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(AppTheme.panel, in: RoundedRectangle(cornerRadius: 16))
    }
}

struct ScreenTitle: View {
    let title: String
    let subtitle: String
    var body: some View {
        VStack(alignment: .leading, spacing: 5) {
            Text(title).font(.largeTitle.bold())
            Text(subtitle).font(.subheadline).foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}
