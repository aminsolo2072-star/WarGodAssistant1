import SwiftUI

struct SensitivityView: View {
    @State private var camera: Double = 110
    @State private var aiming: Double = 85
    @State private var gyro: Double = 220

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 18) {
                    ScreenTitle(title: "灵敏度计算器", subtitle: "记录个人偏好并生成可分享的参考方案")
                    Panel {
                        sensitivitySlider("镜头灵敏度", value: $camera)
                        Divider()
                        sensitivitySlider("开火/瞄准灵敏度", value: $aiming)
                        Divider()
                        sensitivitySlider("陀螺仪灵敏度", value: $gyro)
                    }
                    Panel {
                        Text("当前方案").font(.headline)
                        valueRow("镜头灵敏度", camera)
                        valueRow("开火/瞄准灵敏度", aiming)
                        valueRow("陀螺仪灵敏度", gyro)
                        ShareLink(item: summary) {
                            Label("分享参数", systemImage: "square.and.arrow.up")
                                .frame(maxWidth: .infinity)
                        }
                        .buttonStyle(.borderedProminent)
                        .tint(.mint)
                    }
                    Text("参数仅作为个人记录起点。实际手感会因设备、帧率、操作方式和游戏版本而不同。")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                .padding()
            }
            .background(AppTheme.background)
            .toolbar(.hidden, for: .navigationBar)
        }
    }

    private var summary: String {
        "我的灵敏度参考\n镜头：\(Int(camera))\n开火/瞄准：\(Int(aiming))\n陀螺仪：\(Int(gyro))"
    }

    private func sensitivitySlider(_ title: String, value: Binding<Double>) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(title).font(.headline)
                Spacer()
                Text("\(Int(value.wrappedValue))").monospacedDigit().foregroundStyle(.mint)
            }
            Slider(value: value, in: 0...400, step: 1).tint(.mint)
        }
    }

    private func valueRow(_ title: String, _ value: Double) -> some View {
        HStack {
            Text(title).foregroundStyle(.secondary)
            Spacer()
            Text("\(Int(value))").bold().monospacedDigit()
        }
    }
}
