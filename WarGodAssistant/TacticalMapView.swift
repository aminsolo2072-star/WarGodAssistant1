import SwiftUI

struct TacticalMapView: View {
    private let locations: [MapLocation] = [
        .init(name: "资源区 A", kind: "高资源", x: 0.24, y: 0.28),
        .init(name: "载具点 B", kind: "载具参考", x: 0.70, y: 0.35),
        .init(name: "观察点 C", kind: "高地参考", x: 0.54, y: 0.72),
        .init(name: "转移点 D", kind: "路线参考", x: 0.82, y: 0.78)
    ]

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 18) {
                    ScreenTitle(title: "战术地图", subtitle: "独立战术标记板 · 示例坐标，不代表游戏实时数据")
                    Panel {
                        HStack {
                            Label("示意地图", systemImage: "map")
                                .font(.headline)
                            Spacer()
                            Text("离线")
                                .font(.caption.bold())
                                .foregroundStyle(.mint)
                        }
                        GeometryReader { proxy in
                            ZStack {
                                RoundedRectangle(cornerRadius: 12)
                                    .fill(Color(red: 0.12, green: 0.20, blue: 0.18))
                                Path { path in
                                    let w = proxy.size.width
                                    let h = proxy.size.height
                                    for i in 1..<5 {
                                        let x = CGFloat(i) * w / 5
                                        let y = CGFloat(i) * h / 5
                                        path.move(to: CGPoint(x: x, y: 0))
                                        path.addLine(to: CGPoint(x: x, y: h))
                                        path.move(to: CGPoint(x: 0, y: y))
                                        path.addLine(to: CGPoint(x: w, y: y))
                                    }
                                }
                                .stroke(.white.opacity(0.10), lineWidth: 1)
                                Circle().stroke(.mint.opacity(0.7), lineWidth: 2)
                                    .frame(width: proxy.size.width * 0.42)
                                    .position(x: proxy.size.width * 0.55, y: proxy.size.height * 0.48)
                                ForEach(locations) { item in
                                    VStack(spacing: 3) {
                                        Image(systemName: item.symbol)
                                            .font(.headline)
                                            .foregroundStyle(.black)
                                            .padding(8)
                                            .background(.mint, in: Circle())
                                        Text(item.name)
                                            .font(.caption2.bold())
                                            .foregroundStyle(.white)
                                            .padding(.horizontal, 5)
                                            .padding(.vertical, 3)
                                            .background(.black.opacity(0.65), in: Capsule())
                                    }
                                    .position(x: proxy.size.width * item.x, y: proxy.size.height * item.y)
                                }
                            }
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                        }
                        .frame(height: 300)
                        Text("可在此添加你自行绘制或获授权使用的地图底图，并维护自定义标记。")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                    Panel {
                        Text("标记说明").font(.headline)
                        ForEach(locations) { item in
                            HStack {
                                Image(systemName: item.symbol).foregroundStyle(.mint)
                                Text(item.name)
                                Spacer()
                                Text(item.kind).foregroundStyle(.secondary).font(.caption)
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
}

private struct MapLocation: Identifiable {
    let id = UUID()
    let name: String
    let kind: String
    let x: CGFloat
    let y: CGFloat
    var symbol: String {
        switch kind {
        case "高资源": return "shippingbox.fill"
        case "载具参考": return "car.fill"
        case "高地参考": return "binoculars.fill"
        default: return "arrow.triangle.turn.up.right.diamond.fill"
        }
    }
}
