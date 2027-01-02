import SwiftUI
import AVFoundation

// 自定义录音提示音：录自己的声音 / 试听 / 导出。提示音保留，不改系统文件。
final class Recorder: ObservableObject {
    @Published var isRecording = false
    @Published var fileURL: URL?
    private var recorder: AVAudioRecorder?
    private var player: AVAudioPlayer?

    func toggle() { isRecording ? stop() : start() }

    private func start() {
        AVAudioSession.sharedInstance().requestRecordPermission { [weak self] granted in
            guard granted, let self else { return }
            DispatchQueue.main.async {
                let session = AVAudioSession.sharedInstance()
                try? session.setCategory(.playAndRecord, mode: .default, options: [.defaultToSpeaker])
                try? session.setActive(true)
                let url = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
                    .appendingPathComponent("my-beep.m4a")
                let settings: [String: Any] = [
                    AVFormatIDKey: Int(kAudioFormatMPEG4AAC),
                    AVSampleRateKey: 44100, AVNumberOfChannelsKey: 1,
                    AVEncoderAudioQualityKey: AVAudioQuality.high.rawValue
                ]
                self.recorder = try? AVAudioRecorder(url: url, settings: settings)
                self.recorder?.record()
                self.fileURL = url
                self.isRecording = true
            }
        }
    }

    private func stop() { recorder?.stop(); isRecording = false }

    func play() {
        guard let fileURL else { return }
        player = try? AVAudioPlayer(contentsOf: fileURL)
        player?.play()
    }
}

struct ContentView: View {
    @StateObject private var rec = Recorder()

    var body: some View {
        VStack(spacing: 24) {
            Text("自定义录音提示音").font(.largeTitle.bold())
            Text("录一句你自己的提示，比如「本次通话将录音」")
                .foregroundStyle(.secondary).multilineTextAlignment(.center)

            Button(rec.isRecording ? "停止录制" : "开始录制") { rec.toggle() }
                .font(.title3.bold())
                .frame(maxWidth: .infinity, minHeight: 56)
                .background(rec.isRecording ? Color.red : Color.blue)
                .foregroundStyle(.white).clipShape(RoundedRectangle(cornerRadius: 14))

            if rec.fileURL != nil {
                Button("试听") { rec.play() }.font(.title3)
                if let url = rec.fileURL {
                    ShareLink(item: url) { Text("导出 / 分享提示音文件").font(.title3) }
                }
            }
            Spacer()
        }
        .padding(24)
    }
}
