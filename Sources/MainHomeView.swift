import SwiftUI

struct MainHomeView: View {
    @StateObject private var voice = VoiceHelper()
    
    var body: some View {
        NavigationView {
            ZStack {
                LinearGradient(colors: [Color.pink.opacity(0.15), Color.orange.opacity(0.12)], startPoint: .topLeading, endPoint: .bottomTrailing).ignoresSafeArea()
                VStack(spacing: 18) {
                    Text("🎀 Bé Giỏi Tiếng Việt 🎀")
                        .font(.system(size: 30, weight: .heavy, design: .rounded))
                        .foregroundColor(.pink).padding(.top, 12)
                    
                    NavigationLink(destination: SpellingPracticeView(voice: voice)) {
                        HomeCard(title: "1. Luyện Đánh Vần & Từ Ghép", sub: "Chạm để nghe đánh vần chuẩn tiếng Việt", icon: "mouth.fill", color: .blue)
                    }
                    NavigationLink(destination: StoryReaderView(voice: voice)) {
                        HomeCard(title: "2. Đọc Đồng Dao & Thơ", sub: "Chạm từng câu để tập đọc trôi chảy", icon: "book.fill", color: .orange)
                    }
                    NavigationLink(destination: WordTracingView(voice: voice)) {
                        HomeCard(title: "3. Tập Viết Từ Ghép", sub: "Tô nét chữ liền mạch tiền lớp 1", icon: "pencil.and.outline", color: .purple)
                    }
                    NavigationLink(destination: WordPuzzleView(voice: voice)) {
                        HomeCard(title: "4. Thử Thách Ghép Chữ", sub: "Xếp chữ cái & dấu thanh nhận ngôi sao", icon: "puzzlepiece.fill", color: .green)
                    }
                    Spacer()
                }.padding()
            }
            .onAppear { voice.speak("Chào mừng con đến với góc học tiếng Việt!") }
        }.navigationViewStyle(.stack)
    }
}

struct HomeCard: View {
    let title: String; let sub: String; let icon: String; let color: Color
    var body: some View {
        HStack(spacing: 14) {
            Image(systemName: icon).font(.system(size: 32)).foregroundColor(.white).frame(width: 62, height: 62).background(color).cornerRadius(16)
            VStack(alignment: .leading, spacing: 4) {
                Text(title).font(.headline).foregroundColor(.primary)
                Text(sub).font(.caption).foregroundColor(.secondary)
            }
            Spacer()
            Image(systemName: "chevron.right").foregroundColor(.gray)
        }
        .padding().background(Color(.systemBackground)).cornerRadius(20).shadow(color: color.opacity(0.18), radius: 6, y: 3)
    }
}

struct SpellingPracticeView: View {
    @ObservedObject var voice: VoiceHelper
    let cols = [GridItem(.flexible()), GridItem(.flexible())]
    var body: some View {
        ScrollView {
            LazyVGrid(columns: cols, spacing: 14) {
                ForEach(wordBank) { item in
                    Button(action: { voice.speak(item.spell, rate: 0.42) }) {
                        VStack(spacing: 8) {
                            Text(item.emoji).font(.system(size: 48))
                            Text(item.word).font(.title3).bold().foregroundColor(.primary)
                            Text("Chạm nghe đánh vần").font(.caption2).foregroundColor(.blue)
                        }
                        .frame(maxWidth: .infinity).padding(.vertical, 16)
                        .background(Color.blue.opacity(0.1)).cornerRadius(20)
                    }
                }
            }.padding()
        }.navigationTitle("Luyện Đánh Vần")
    }
}
