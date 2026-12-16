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
              let encoded = clean.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) else { return }
        let fullLink = "https://translate.google" + ".com/translate_tts?ie=UTF-8&client=tw-ob&tl=vi&q=" + encoded
        if let url = URL(string: fullLink) {
            player?.pause()
            player = AVPlayer(playerItem: AVPlayerItem(url: url))
            player?.play()
        } else {
            let u = AVSpeechUtterance(string: clean)
            u.voice = AVSpeechSynthesisVoice(language: "vi-VN")
            u.rate = rate
            synth.speak(u)
        }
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
