import SwiftUI

// Trò chơi 5: Lật thẻ trí nhớ (Tìm cặp Hình & Chữ)
struct MemoryCard: Identifiable {
    let id = UUID()
    let pairId: UUID
    let content: String
    let isEmoji: Bool
    var isFaceUp = false
    var isMatched = false
}

struct MemoryGameView: View {
    @ObservedObject var voice: VoiceHelper
    @State private var cards: [MemoryCard] = []
    @State private var firstIndex: Int? = nil
    @State private var moves = 0
    let cols = [GridItem(.flexible()), GridItem(.flexible()), GridItem(.flexible())]
    
    var body: some View {
        VStack(spacing: 16) {
            HStack {
                Text("Số lượt lật: \(moves)").font(.headline).foregroundColor(.blue)
                Spacer()
                Button("Chơi ván mới") { setupGame() }.buttonStyle(.borderedProminent).tint(.green)
            }.padding(.horizontal)
            
            LazyVGrid(columns: cols, spacing: 12) {
                ForEach(Array(cards.enumerated()), id: \.element.id) { idx, card in
                    ZStack {
                        RoundedRectangle(cornerRadius: 16)
                            .fill(card.isFaceUp || card.isMatched ? Color.orange.opacity(0.18) : Color.blue)
                            .frame(height: 95)
                        if card.isFaceUp || card.isMatched {
                            Text(card.content)
                                .font(card.isEmoji ? .system(size: 42) : .system(size: 18, weight: .heavy, design: .rounded))
                                .foregroundColor(.primary)
                                .multilineTextAlignment(.center)
                                .padding(4)
                        } else {
                            Image(systemName: "questionmark").font(.title).foregroundColor(.white)
                        }
                    }
                    .opacity(card.isMatched ? 0.5 : 1.0)
                    .onTapGesture { flipCard(at: idx) }
                }
            }.padding(.horizontal)
            Spacer()
        }
        .padding(.top)
        .navigationTitle("Lật Thẻ Trí Nhớ")
        .onAppear { setupGame() }
    }
    
    func setupGame() {
        let sample = Array(wordBank.shuffled().prefix(6))
        var deck: [MemoryCard] = []
        for item in sample {
            deck.append(MemoryCard(pairId: item.id, content: item.emoji, isEmoji: true))
            deck.append(MemoryCard(pairId: item.id, content: item.word, isEmoji: false))
        }
        cards = deck.shuffled()
        firstIndex = nil
        moves = 0
        voice.speak("Bé hãy lật thẻ tìm cặp hình và chữ giống nhau nhé!")
    }
    
    func flipCard(at idx: Int) {
        guard !cards[idx].isFaceUp, !cards[idx].isMatched else { return }
        cards[idx].isFaceUp = true
        if !cards[idx].isEmoji { voice.speak(cards[idx].content) }
        
        if let first = firstIndex {
            moves += 1
            if cards[first].pairId == cards[idx].pairId {
                cards[first].isMatched = true
                cards[idx].isMatched = true
                voice.speak("Giỏi quá! Đúng một cặp rồi!")
                firstIndex = nil
            } else {
                let second = idx
                firstIndex = nil
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.9) {
                    cards[first].isFaceUp = false
                    cards[second].isFaceUp = false
                }
            }
        } else {
            firstIndex = idx
        }
    }
}

// Trò chơi 6: Nghe cô giáo đọc - Chọn hình đúng
struct ListenAndPickView: View {
    @ObservedObject var voice: VoiceHelper
    @State private var target: WordCard = wordBank[0]
    @State private var choices: [WordCard] = []
    @State private var score = 0
    @State private var feedback = "Nghe cô đọc và chọn hình đúng nhé!"
    
    var body: some View {
        VStack(spacing: 22) {
            Text("Điểm của bé: ⭐️ \(score)").font(.title2).bold().foregroundColor(.orange)
            Button(action: { voice.speak("Bé hãy chọn hình \(target.word)") }) {
                Label("Nghe cô đọc lại", systemImage: "speaker.wave.3.fill").font(.headline).padding().background(Color.pink).foregroundColor(.white).cornerRadius(16)
            }
            Text(feedback).font(.headline).foregroundColor(.purple)
            
            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 16) {
                ForEach(choices) { item in
                    Button(action: { check(item) }) {
                        VStack(spacing: 8) {
                            Text(item.emoji).font(.system(size: 64))
                            Text(item.word).font(.headline).foregroundColor(.primary)
                        }
                        .frame(maxWidth: .infinity).frame(height: 140)
                        .background(Color.blue.opacity(0.12)).cornerRadius(22)
                    }
                }
            }.padding(.horizontal)
            Spacer()
        }
        .padding(.top)
        .navigationTitle("Nghe Đọc Chọn Hình")
        .onAppear { nextRound() }
    }
    
    func nextRound() {
        choices = Array(wordBank.shuffled().prefix(4))
        target = choices.randomElement()!
        feedback = "Bé hãy chọn hình..."
        voice.speak("Bé hãy chọn hình \(target.word)")
    }
    
    func check(_ item: WordCard) {
        if item == target {
            score += 1
            feedback = "🎉 Hoan hô! Chính xác!"
            voice.speak("Hoan hô! Bé giỏi quá, đây là \(target.word)")
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.8) { nextRound() }
        } else {
            feedback = "🙈 Chưa đúng rồi, thử lại nhé!"
            voice.speak("Chưa đúng rồi, đó là \(item.word), bé chọn lại nhé")
        }
    }
}
