import SwiftUI

struct StatsView: View {
    @AppStorage("matchesPlayed") private var matchesPlayed = 20
    @AppStorage("eliminations") private var eliminations = 48
    @AppStorage("wins") private var wins = 5

    private var kd: Double {
        guard matchesPlayed > 0 else { return 0 }
        return Double(eliminations) / Double(matchesPlayed)
    }

    private var winRate: Double {
        guard matchesPlayed > 0 else { return 0 }
        return Double(wins) / Double(matchesPlayed) * 100
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 18) {
                    ScreenTitle(title: "战绩分析", subtitle: "手动录入数据 · 保存在本机")
                    Panel {
                        Text("录入战绩").font(.headline)
                        numberStepper("比赛场次", value: $matchesPlayed, range: 0...9999)
                        numberStepper("淘汰数", value: $eliminations, range: 0...99999)
                        numberStepper("胜利场次", value: $wins, range: 0...9999)
                    }
                    LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                        statCard("场均淘汰", String(format: "%.2f", kd), "target")
                        statCard("胜率", String(format: "%.1f%%", winRate), "trophy.fill")
                    }
                    Panel {
                        Text("分析提示").font(.headline)
                        Text("持续记录多场数据，观察场均淘汰和胜率的变化。建议按相同统计口径录入，避免不同模式的数据混在一起。")
                            .foregroundStyle(.secondary)
                    }
                }
                .padding()
            }
            .background(AppTheme.background)
            .toolbar(.hidden, for: .navigationBar)
        }
    }

    private func numberStepper(_ title: String, value: Binding<Int>, range: ClosedRange<Int>) -> some View {
        Stepper(value: value, in: range) {
            HStack {
                Text(title)
                Spacer()
                Text("\(value.wrappedValue)").monospacedDigit().foregroundStyle(.mint)
            }
        }
    }

    private func statCard(_ title: String, _ value: String, _ icon: String) -> some View {
        Panel {
            Image(systemName: icon).foregroundStyle(.mint).font(.title2)
            Text(value).font(.title.bold()).monospacedDigit()
            Text(title).font(.caption).foregroundStyle(.secondary)
        }
    }
}
