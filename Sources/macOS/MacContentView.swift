import SwiftUI
import AVFoundation

// macOS 版：录制 / 试听 / 导出自己的提示音（与 iOS 共用 Recorder 逻辑时注意平台差异）
struct MacContentView: View {
    @State private var status = "点开始，录一句你的提示语音"
    var body: some View {
        VStack(spacing: 16) {
            Text("自定义录音提示音").font(.largeTitle.bold())
            Text(status).foregroundStyle(.secondary)
            Text("录制逻辑见 iOS 版 ContentView，macOS 需在 Signing & Capabilities 打开 Audio Input。")
                .font(.footnote).foregroundStyle(.secondary)
        }
        .padding(32)
        .frame(minWidth: 420, minHeight: 260)
    }
}
