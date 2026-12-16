import SwiftUI

struct MainHomeView: View {
    @StateObject private var voice = VoiceHelper()
    
    var body: some View {
        NavigationView {
            ZStack {
                LinearGradient(colors: [Color.pink.opacity(0.15), Color.orange.opacity(0.12)], startPoint: .topLeading, endPoint: .bottomTrailing).ignoresSafeArea()
                ScrollView {
                    VStack(spacing: 14) {
                        Text("🎀 Bé Giỏi Tiếng Việt 🎀")
                            .font(.system(size: 28, weight: .heavy, design: .rounded))
                            .foregroundColor(.pink).padding(.top, 8)
                        
                        NavigationLink(destination: SpellingPracticeView(voice: voice)) {
                            HomeCard(title: "1. Đánh Vần 4 Chủ Đề", sub: "40 từ ghép: Gia đình, Động vật, Hoa quả...", icon: "mouth.fill", color: .blue)
                        }
                        NavigationLink(destination: ListenAndPickView(voice: voice)) {
                            HomeCard(title: "2. Trò Chơi: Nghe & Chọn Hình", sub: "Nghe giọng cô giáo đọc và chọn hình đúng", icon: "ear.fill", color: .pink)
                        }
                        NavigationLink(destination: MemoryGameView(voice: voice)) {
                            HomeCard(title: "3. Trò Chơi: Lật Thẻ Trí Nhớ", sub: "Tìm cặp hình minh họa khớp với từ vựng", icon: "square.grid.2x2.fill", color: .teal)
                        }
                        NavigationLink(destination: WordPuzzleView(voice: voice)) {
                            HomeCard(title: "4. Trò Chơi: Ghép Chữ Tạo Từ", sub: "Xếp chữ cái có dấu nhận ngôi sao thưởng", icon: "puzzlepiece.fill", color: .green)
                        }
                        NavigationLink(destination: StoryReaderView(voice: voice)) {
                            HomeCard(title: "5. Đọc Thơ & Đồng Dao", sub: "8 bài thơ hay, chạm từng câu để nghe đọc", icon: "book.fill", color: .orange)
                        }
                        NavigationLink(destination: WordTracingView(voice: voice)) {
                            HomeCard(title: "6. Tập Viết Từ Ghép", sub: "Luyện tô nét chữ liền mạch tiền lớp 1", icon: "pencil.and.outline", color: .purple)
                        }
                    }.padding()
                }
            }
            .onAppear { voice.speak("Chào mừng bé đến với góc học tiếng Việt!") }
        }.navigationViewStyle(.stack)
    }
}

struct HomeCard: View {
    let title: String; let sub: String; let icon: String; let color: Color
    var body: some View {
        HStack(spacing: 14) {
            Image(systemName: icon).font(.system(size: 28)).foregroundColor(.white).frame(width: 56, height: 56).background(color).cornerRadius(14)
            VStack(alignment: .leading, spacing: 3) {
                Text(title).font(.headline).foregroundColor(.primary)
                Text(sub).font(.caption).foregroundColor(.secondary).lineLimit(1)
            }
            Spacer()
            Image(systemName: "chevron.right").foregroundColor(.gray)
        }
        .padding(12).background(Color(.systemBackground)).cornerRadius(18).shadow(color: color.opacity(0.18), radius: 5, y: 2)
    }
}

struct SpellingPracticeView: View {
    @ObservedObject var voice: VoiceHelper
    @State private var selectedCat = "Gia đình"
    let categories = ["Gia đình", "Động vật", "Hoa quả", "Thế giới"]
    let cols = [GridItem(.flexible()), GridItem(.flexible())]
    
    var filteredWords: [WordCard] { wordBank.filter { $0.category == selectedCat } }
    
    var body: some View {
        VStack(spacing: 12) {
            Picker("Chủ đề", selection: $selectedCat) {
                ForEach(categories, id: \.self) { Text($0).tag($0) }
            }
            .pickerStyle(.segmented)
            .padding(.horizontal)
            
            ScrollView {
                LazyVGrid(columns: cols, spacing: 14) {
                    ForEach(filteredWords) { item in
                        Button(action: { voice.speak(item.spell) }) {
                            VStack(spacing: 8) {
                                Text(item.emoji).font(.system(size: 48))
                                Text(item.word).font(.title3).bold().foregroundColor(.primary)
                                Text("Chạm nghe cô đánh vần").font(.caption2).foregroundColor(.blue)
                            }
                            .frame(maxWidth: .infinity).padding(.vertical, 16)
                            .background(Color.blue.opacity(0.1)).cornerRadius(20)
                        }
                    }
                }.padding()
            }
        }
        .navigationTitle("Đánh Vần Theo Chủ Đề")
    }
}
