import SwiftUI
import AVFoundation

@main
struct BeHocTiengVietApp: App {
    init() {
        try? AVAudioSession.sharedInstance().setCategory(.playback, mode: .default)
        try? AVAudioSession.sharedInstance().setActive(true)
    }
    var body: some Scene {
        WindowGroup {
            MainHomeView()
        }
    }
}

class VoiceHelper: ObservableObject {
    private let synth = AVSpeechSynthesizer()
    
    func speak(_ text: String, rate: Float = 0.44) {
        if synth.isSpeaking { synth.stopSpeaking(at: .immediate) }
        let u = AVSpeechUtterance(string: text)
        u.voice = AVSpeechSynthesisVoice(language: "vi-VN")
        u.rate = rate
        u.pitchMultiplier = 1.12
        synth.speak(u)
    }
}

struct WordCard: Identifiable, Equatable {
    let id = UUID()
    let word: String
    let spell: String
    let emoji: String
    let letters: [String]
}

let wordBank: [WordCard] = [
    WordCard(word: "CON MÈO", spell: "Cờ on con. Mờ eo meo huyền mèo. Con mèo.", emoji: "🐱", letters: ["M", "È", "O"]),
    WordCard(word: "BÔNG HOA", spell: "Bờ ông bông. Hờ oa hoa. Bông hoa.", emoji: "🌸", letters: ["H", "O", "A"]),
    WordCard(word: "QUẢ TÁO", spell: "Quờ a qua hỏi quả. Tờ ao tao sắc táo. Quả táo.", emoji: "🍎", letters: ["T", "Á", "O"]),
    WordCard(word: "MẶT TRỜI", spell: "Mờ ăt măt nặng mặt. Trờ ơi trơi huyền trời. Mặt trời.", emoji: "☀️", letters: ["M", "Ặ", "T"]),
    WordCard(word: "CON CÁ", spell: "Cờ on con. Cờ a ca sắc cá. Con cá.", emoji: "🐟", letters: ["C", "Á"]),
    WordCard(word: "BỐ MẸ", spell: "Bờ ô bô sắc bố. Mờ e me nặng mẹ. Bố mẹ.", emoji: "👨‍👩‍👧", letters: ["B", "Ố"]),
    WordCard(word: "NGÔI SAO", spell: "Ngờ ôi ngôi. Sờ ao sao. Ngôi sao.", emoji: "⭐️", letters: ["S", "A", "O"]),
    WordCard(word: "XE ĐẠP", spell: "Xờ e xe. Đờ ap đap nặng đạp. Xe đạp.", emoji: "🚲", letters: ["Đ", "Ạ", "P"])
]

struct StoryItem: Identifiable {
    let id = UUID()
    let title: String
    let emoji: String
    let lines: [String]
}

let shortStories: [StoryItem] = [
    StoryItem(title: "Con Cò Bé Bé", emoji: "🦢", lines: [
        "Con cò bé bé,",
        "Nó đậu cành tre,",
        "Đi không hỏi mẹ,",
        "Biết đi đường nào?"
    ]),
    StoryItem(title: "Yêu Mẹ", emoji: "❤️", lines: [
        "Mẹ đi làm,",
        "Từ sáng sớm,",
        "Dậy thổi cơm,",
        "Kho thịt cá,",
        "Em kề má,",
        "Được mẹ thơm!"
    ]),
    StoryItem(title: "Chiếc Đèn Ông Sao", emoji: "🌟", lines: [
        "Chiếc đèn ông sao,",
        "Sao năm cánh tươi màu,",
        "Cán đây rất dài,",
        "Cán cao qua đầu."
    ])
]
