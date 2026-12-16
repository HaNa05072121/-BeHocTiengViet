import SwiftUI

// 1. Góc Đọc Đồng Dao & Thơ Thiếu Nhi
struct StoryReaderView: View {
    @ObservedObject var voice: VoiceHelper
    @State private var selectedStory = shortStories[0]
    @State private var activeLineIndex: Int? = nil
    
    var body: some View {
        VStack(spacing: 16) {
            Picker("Chọn bài", selection: $selectedStory.title) {
                ForEach(shortStories) { s in Text("\(s.emoji) \(s.title)").tag(s.title) }
            }
            .pickerStyle(.segmented)
            .onChange(of: selectedStory.title) { newTitle in
                if let found = shortStories.first(where: { $0.title == newTitle }) { selectedStory = found; activeLineIndex = nil }
            }
            
            Text(selectedStory.emoji).font(.system(size: 64))
            Text(selectedStory.title).font(.title).bold().foregroundColor(.pink)
            
            VStack(spacing: 12) {
                ForEach(Array(selectedStory.lines.enumerated()), id: \.offset) { idx, line in
                    Text(line)
                        .font(.system(size: 24, weight: .semibold, design: .rounded))
                        .padding(.horizontal, 16).padding(.vertical, 8)
                        .background(activeLineIndex == idx ? Color.yellow.opacity(0.4) : Color.clear)
                        .cornerRadius(12)
                        .onTapGesture {
                            activeLineIndex = idx
                            voice.speak(line, rate: 0.42)
                        }
                }
            }
            .padding()
            .background(Color(.secondarySystemBackground))
            .cornerRadius(20)
            
            Button(action: { voice.speak(selectedStory.lines.joined(separator: " "), rate: 0.43) }) {
                Label("Nghe đọc cả bài", systemImage: "speaker.wave.3.fill").font(.headline).padding().frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent).tint(.orange)
            Spacer()
        }
        .padding()
        .navigationTitle("Đọc Đồng Dao")
    }
}

// 2. Góc Tập Viết Từ Ghép
struct WordTracingView: View {
    @ObservedObject var voice: VoiceHelper
    @State private var idx = 0
    @State private var lines: [[CGPoint]] = []
    @State private var curLine: [CGPoint] = []
    
    var item: WordCard { wordBank[idx] }
    
    var body: some View {
        VStack(spacing: 14) {
            HStack {
                Button(action: { if idx > 0 { idx -= 1; lines.removeAll(); voice.speak("Tập viết từ \(item.word)") } }) { Image(systemName: "arrow.left.circle.fill").font(.largeTitle) }.disabled(idx == 0)
                Spacer()
                Text("\(item.emoji) \(item.word)").font(.title2).bold()
                Spacer()
                Button(action: { if idx < wordBank.count - 1 { idx += 1; lines.removeAll(); voice.speak("Tập viết từ \(item.word)") } }) { Image(systemName: "arrow.right.circle.fill").font(.largeTitle) }.disabled(idx == wordBank.count - 1)
            }
            
            ZStack {
                RoundedRectangle(cornerRadius: 24).fill(Color(.secondarySystemBackground))
                Text(item.word).font(.system(size: 64, weight: .heavy, design: .rounded)).foregroundColor(.gray.opacity(0.25))
                Canvas { ctx, _ in
                    for l in lines { var p = Path(); p.addLines(l); ctx.stroke(p, with: .color(.pink), style: StrokeStyle(lineWidth: 14, lineCap: .round, lineJoin: .round)) }
                    var cp = Path(); cp.addLines(curLine); ctx.stroke(cp, with: .color(.pink), style: StrokeStyle(lineWidth: 14, lineCap: .round, lineJoin: .round))
                }
                .gesture(DragGesture(minimumDistance: 0).onChanged { curLine.append($0.location) }.onEnded { _ in lines.append(curLine); curLine = [] })
            }
            .frame(maxHeight: 320)
            
            Button(action: { lines.removeAll() }) { Label("Xóa viết lại", systemImage: "trash").bold().frame(maxWidth: .infinity).padding(8) }.buttonStyle(.borderedProminent).tint(.red)
            Spacer()
        }
        .padding()
        .navigationTitle("Tập Viết Từ")
        .onAppear { voice.speak("Bé hãy tập viết từ \(item.word)") }
    }
}

// 3. Thử Thách Ghép Chữ Tạo Từ
struct WordPuzzleView: View {
    @ObservedObject var voice: VoiceHelper
    @State private var idx = 0
    @State private var picked: [String] = []
    @State private var pool: [String] = []
    @State private var score = 0
    
    var item: WordCard { wordBank[idx] }
    
    var body: some View {
        VStack(spacing: 20) {
            Text("Ngôi sao của bé: ⭐️ \(score)").font(.title2).bold().foregroundColor(.orange)
            Text(item.emoji).font(.system(size: 80))
            Text("Ghép chữ tạo từ: \(item.word)").font(.headline).foregroundColor(.secondary)
            
            HStack(spacing: 12) {
                ForEach(0..<item.letters.count, id: \.self) { i in
                    Text(i < picked.count ? picked[i] : "_")
                        .font(.system(size: 36, weight: .heavy, design: .rounded))
                        .frame(width: 60, height: 65)
                        .background(Color.blue.opacity(0.15)).cornerRadius(14)
                }
            }
            
            HStack(spacing: 14) {
                ForEach(pool, id: \.self) { ch in
                    Button(action: { selectChar(ch) }) {
                        Text(ch).font(.system(size: 34, weight: .bold)).frame(width: 60, height: 60).background(Color.orange).foregroundColor(.white).cornerRadius(14)
                    }
                }
            }
            Button("Làm lại từ này") { setup() }.foregroundColor(.red)
            Spacer()
        }
        .padding()
        .navigationTitle("Ghép Chữ Tạo Từ")
        .onAppear { setup() }
    }
    
    func setup() {
        picked = []
        pool = item.letters.shuffled()
        voice.speak("Bé hãy ghép chữ cho hình \(item.word)")
    }
    
    func selectChar(_ ch: String) {
        picked.append(ch)
        if let pos = pool.firstIndex(of: ch) { pool.remove(at: pos) }
        if picked == item.letters {
            score += 1
            voice.speak("Hoan hô! Bé giỏi quá, \(item.word)")
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.8) {
                idx = (idx + 1) % wordBank.count
                setup()
            }
        } else if picked.count == item.letters.count {
            voice.speak("Chưa đúng thứ tự rồi, bé thử xếp lại nhé!")
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.2) { setup() }
        }
    }
}
