import SwiftUI

struct Weapon: Identifiable {
    let id = UUID()
    let name: String
    let category: String
    let note: String
    let damage: Int
    let rate: Int
}

struct WeaponLibraryView: View {
    @State private var searchText = ""
    @State private var selectedCategory = "全部"

    private let weapons = [
        Weapon(name: "突击步枪示例", category: "步枪", note: "适合中近距离；数值为演示占位", damage: 41, rate: 75),
        Weapon(name: "精确射手步枪示例", category: "射手步枪", note: "适合中远距离；数值为演示占位", damage: 55, rate: 35),
        Weapon(name: "狙击步枪示例", category: "狙击枪", note: "单发高伤害；数值为演示占位", damage: 90, rate: 15),
        Weapon(name: "冲锋枪示例", category: "冲锋枪", note: "近距离连续射击；数值为演示占位", damage: 32, rate: 90)
    ]

    private var filtered: [Weapon] {
        weapons.filter {
            (selectedCategory == "全部" || $0.category == selectedCategory) &&
            (searchText.isEmpty || $0.name.localizedCaseInsensitiveContains(searchText))
        }
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 16) {
                    ScreenTitle(title: "枪械数据库", subtitle: "可维护的资料模板 · 演示数据并非官方参数")
                    TextField("搜索枪械", text: $searchText)
                        .textFieldStyle(.roundedBorder)
                    Picker("类别", selection: $selectedCategory) {
                        ForEach(["全部", "步枪", "射手步枪", "狙击枪", "冲锋枪"], id: \.self) { Text($0) }
                    }
                    .pickerStyle(.segmented)
                    ForEach(filtered) { weapon in
                        Panel {
                            HStack {
                                VStack(alignment: .leading, spacing: 5) {
                                    Text(weapon.name).font(.headline)
                                    Text(weapon.category).font(.caption).foregroundStyle(.mint)
                                }
                                Spacer()
                                Image(systemName: "scope").font(.title2).foregroundStyle(.mint)
                            }
                            Text(weapon.note).font(.caption).foregroundStyle(.secondary)
                            HStack {
                                metric("伤害参考", "\(weapon.damage)")
                                Spacer()
                                metric("射速参考", "\(weapon.rate)")
                            }
                        }
                    }
                }
                .padding()
            }
            .background(AppTheme.background)
            .toolbar(.hidden, for: .navigationBar)
        }
    }

    private func metric(_ title: String, _ value: String) -> some View {
        VStack(alignment: .leading, spacing: 3) {
            Text(title).font(.caption).foregroundStyle(.secondary)
            Text(value).font(.title3.bold()).foregroundStyle(.mint)
        }
    }
}
