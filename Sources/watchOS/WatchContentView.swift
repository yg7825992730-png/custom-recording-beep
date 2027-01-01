import SwiftUI
import AVFoundation

// Apple Watch 版：播放包内提示音 + 震动。把 my-beep.m4a 放进 Watch App 目标。
struct WatchContentView: View {
    @State private var player: AVAudioPlayer?
    var body: some View {
        VStack(spacing: 12) {
            Text("提示音").font(.headline)
            Button("播放") {
                WKInterfaceDevice.current().play(.notification)
                if let url = Bundle.main.url(forResource: "my-beep", withExtension: "m4a") {
                    player = try? AVAudioPlayer(contentsOf: url)
                    player?.play()
                }
            }
        }
    }
}
