import Foundation

let wordBank: [WordCard] = [
    // Chủ đề 1: Gia đình
    WordCard(category: "Gia đình", word: "BỐ MẸ", spell: "Bờ ô bô sắc bố. Mờ e me nặng mẹ. Bố mẹ.", emoji: "👨‍👩‍👧", letters: ["B", "Ố", "M", "Ẹ"]),
    WordCard(category: "Gia đình", word: "ÔNG BÀ", spell: "Ô ngờ ông. Bờ a ba huyền bà. Ông bà.", emoji: "👴👵", letters: ["Ô", "N", "G", "B", "À"]),
    WordCard(category: "Gia đình", word: "EM BÉ", spell: "E mờ em. Bờ e be sắc bé. Em bé.", emoji: "👶", letters: ["E", "M", "B", "É"]),
    WordCard(category: "Gia đình", word: "NGÔI NHÀ", spell: "Ngờ ôi ngôi. Nhờ a nha huyền nhà. Ngôi nhà.", emoji: "🏠", letters: ["N", "H", "À"]),
    WordCard(category: "Gia đình", word: "CÁI GIƯỜNG", spell: "Cờ ai cai sắc cái. Giờ ương giương huyền giường. Cái giường.", emoji: "🛏️", letters: ["G", "I", "Ư", "Ờ", "N", "G"]),
    WordCard(category: "Gia đình", word: "ĐỒNG HỒ", spell: "Đờ ông đông huyền đồng. Hờ ô hô huyền hồ. Đồng hồ.", emoji: "⏰", letters: ["Đ", "Ồ", "N", "G"]),
    WordCard(category: "Gia đình", word: "CÁI CỐC", spell: "Cờ ai cai sắc cái. Cờ ôc côc sắc cốc. Cái cốc.", emoji: "🥛", letters: ["C", "Ố", "C"]),
    WordCard(category: "Gia đình", word: "ĐÔI DÉP", spell: "Đờ ôi đôi. Dờ ep dep sắc dép. Đôi dép.", emoji: "🩴", letters: ["D", "É", "P"]),
    
    // Chủ đề 2: Động vật
    WordCard(category: "Động vật", word: "CON MÈO", spell: "Cờ on con. Mờ eo meo huyền mèo. Con mèo.", emoji: "🐱", letters: ["M", "È", "O"]),
    WordCard(category: "Động vật", word: "CON CHÓ", spell: "Cờ on con. Chờ o cho sắc chó. Con chó.", emoji: "🐶", letters: ["C", "H", "Ó"]),
    WordCard(category: "Động vật", word: "CON CÁ", spell: "Cờ on con. Cờ a ca sắc cá. Con cá.", emoji: "🐟", letters: ["C", "Á"]),
    WordCard(category: "Động vật", word: "CON GÀ", spell: "Cờ on con. Gờ a ga huyền gà. Con gà.", emoji: "🐔", letters: ["G", "À"]),
    WordCard(category: "Động vật", word: "CON VOI", spell: "Cờ on con. Vờ oi voi. Con voi.", emoji: "🐘", letters: ["V", "O", "I"]),
    WordCard(category: "Động vật", word: "SƯ TỬ", spell: "Sờ ư sư. Tờ ư tư hỏi tử. Sư tử.", emoji: "🦁", letters: ["S", "Ư", "T", "Ử"]),
    WordCard(category: "Động vật", word: "CON THỎ", spell: "Cờ on con. Thờ o tho hỏi thỏ. Con thỏ.", emoji: "🐰", letters: ["T", "H", "Ỏ"]),
    WordCard(category: "Động vật", word: "CON ONG", spell: "Cờ on con. O ngờ ong. Con ong.", emoji: "🐝", letters: ["O", "N", "G"]),
    WordCard(category: "Động vật", word: "CON RÙA", spell: "Cờ on con. Rờ ua rua huyền rùa. Con rùa.", emoji: "🐢", letters: ["R", "Ù", "A"]),
    WordCard(category: "Động vật", word: "CON BƯỚM", spell: "Cờ on con. Bờ ươm bươm sắc bướm. Con bướm.", emoji: "🦋", letters: ["B", "Ư", "Ớ", "M"]),
    
    // Chủ đề 3: Hoa quả & Đồ ăn
    WordCard(category: "Hoa quả", word: "QUẢ TÁO", spell: "Quờ a qua hỏi quả. Tờ ao tao sắc táo. Quả táo.", emoji: "🍎", letters: ["T", "Á", "O"]),
    WordCard(category: "Hoa quả", word: "QUẢ CAM", spell: "Quờ a qua hỏi quả. Cờ am cam. Quả cam.", emoji: "🍊", letters: ["C", "A", "M"]),
    WordCard(category: "Hoa quả", word: "QUẢ CHUỐI", spell: "Quờ a qua hỏi quả. Chờ uôi chuôi sắc chuối. Quả chuối.", emoji: "🍌", letters: ["C", "H", "U", "Ố", "I"]),
    WordCard(category: "Hoa quả", word: "DƯA HẤU", spell: "Dờ ưa dưa. Hờ âu hâu sắc hấu. Dưa hấu.", emoji: "🍉", letters: ["D", "Ư", "A"]),
    WordCard(category: "Hoa quả", word: "QUẢ DÂU", spell: "Quờ a qua hỏi quả. Dờ âu dâu. Quả dâu.", emoji: "🍓", letters: ["D", "Â", "U"]),
    WordCard(category: "Hoa quả", word: "QUẢ NHO", spell: "Quờ a qua hỏi quả. Nhờ o nho. Quả nho.", emoji: "🍇", letters: ["N", "H", "O"]),
    WordCard(category: "Hoa quả", word: "BÁNH MÌ", spell: "Bờ anh banh sắc bánh. Mờ i mi huyền mì. Bánh mì.", emoji: "🥖", letters: ["B", "Á", "N", "H"]),
    WordCard(category: "Hoa quả", word: "CÂY KEM", spell: "Cờ ây cây. Kờ em kem. Cây kem.", emoji: "🍦", letters: ["K", "E", "M"]),
    
    // Chủ đề 4: Thế giới quanh bé
    WordCard(category: "Thế giới", word: "MẶT TRỜI", spell: "Mờ ăt măt nặng mặt. Trờ ơi trơi huyền trời. Mặt trời.", emoji: "☀️", letters: ["M", "Ặ", "T"]),
    WordCard(category: "Thế giới", word: "MẶT TRĂNG", spell: "Mờ ăt măt nặng mặt. Trờ ăng trăng. Mặt trăng.", emoji: "🌙", letters: ["T", "R", "Ă", "N", "G"]),
    WordCard(category: "Thế giới", word: "NGÔI SAO", spell: "Ngờ ôi ngôi. Sờ ao sao. Ngôi sao.", emoji: "⭐️", letters: ["S", "A", "O"]),
    WordCard(category: "Thế giới", word: "ĐÁM MÂY", spell: "Đờ am đam sắc đám. Mờ ây mây. Đám mây.", emoji: "☁️", letters: ["M", "Â", "Y"]),
    WordCard(category: "Thế giới", word: "BÔNG HOA", spell: "Bờ ông bông. Hờ oa hoa. Bông hoa.", emoji: "🌸", letters: ["H", "O", "A"]),
    WordCard(category: "Thế giới", word: "XE ĐẠP", spell: "Xờ e xe. Đờ ap đap nặng đạp. Xe đạp.", emoji: "🚲", letters: ["Đ", "Ạ", "P"]),
    WordCard(category: "Thế giới", word: "Ô TÔ", spell: "Ô. Tờ ô tô. Ô tô.", emoji: "🚗", letters: ["Ô", "T", "Ô"]),
    WordCard(category: "Thế giới", word: "MÁY BAY", spell: "Mờ ay may sắc máy. Bờ ay bay. Máy bay.", emoji: "✈️", letters: ["B", "A", "Y"])
]

let shortStories: [StoryItem] = [
    StoryItem(title: "Con Cò Bé Bé", emoji: "🦢", lines: ["Con cò bé bé,", "Nó đậu cành tre,", "Đi không hỏi mẹ,", "Biết đi đường nào?"]),
    StoryItem(title: "Yêu Mẹ", emoji: "❤️", lines: ["Mẹ đi làm,", "Từ sáng sớm,", "Dậy thổi cơm,", "Kho thịt cá,", "Em kề má,", "Được mẹ thơm!"]),
    StoryItem(title: "Chiếc Đèn Ông Sao", emoji: "🌟", lines: ["Chiếc đèn ông sao,", "Sao năm cánh tươi màu,", "Cán đây rất dài,", "Cán cao qua đầu."]),
    StoryItem(title: "Con Mèo Trèo Cây Cau", emoji: "🐱", lines: ["Con mèo mà trèo cây cau,", "Hỏi thăm chú chuột đi đâu vắng nhà,", "Chú chuột đi chợ đường xa,", "Mua mắm mua muối giỗ cha chú mèo."]),
    StoryItem(title: "Rửa Mặt Như Mèo", emoji: "🧼", lines: ["Meo meo meo rửa mặt như mèo,", "Xấu xấu lắm chẳng được mẹ yêu,", "Khăn mặt đâu mà ngồi liếm láp,", "Đau mắt rồi lại khóc meo meo."]),
    StoryItem(title: "Công Cha Nghĩa Mẹ", emoji: "👨‍👩‍👧", lines: ["Công cha như núi Thái Sơn,", "Nghĩa mẹ như nước trong nguồn chảy ra,", "Một lòng thờ mẹ kính cha,", "Cho tròn chữ hiếu mới là đạo con."])
]
