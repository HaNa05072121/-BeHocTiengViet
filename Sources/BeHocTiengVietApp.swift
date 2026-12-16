import SwiftUI
import AVFoundation

@main
struct BeHocTiengVietApp: App {
    init() {
        try? AVAudioSession.sharedInstance().setCategory(.playback, mode: .default)
        try? AVAudioSession.sharedInstance().setActive(true)
    }
    var body: some Scene {
        WindowGroup { MainHomeView() }
    }
}

class VoiceHelper: ObservableObject {
    private var player: AVPlayer?
    private let synth = AVSpeechSynthesizer()
    
    func speak(_ text: String, rate: Float = 0.44) {
        let clean = text.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !clean.isEmpty,
              let encoded = clean.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed),
              let url = URL(string: "https://google.com") else {
            fallbackSpeak(clean)
            return
        }
        player?.pause()
        let item = AVPlayerItem(url: url)
        player = AVPlayer(playerItem: item)
        player?.play()
    }
    
    private func fallbackSpeak(_ text: String) {
        let u = AVSpeechUtterance(string: text)
        u.voice = AVSpeechSynthesisVoice(language: "vi-VN")
        u.rate = 0.44
        synth.speak(u)
    }
}

struct WordCard: Identifiable, Equatable {
    let id = UUID()
    let category: String
    let word: String
    let spell: String
    let emoji: String
    let letters: [String]
}

struct StoryItem: Identifiable {
    let id = UUID()
    var title: String
    let emoji: String
    let lines: [String]
}
