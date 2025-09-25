import SwiftUI

/// 一個小王子風格的剪刀石頭布遊戲視圖。
///
/// 使用者可以從剪刀、石頭、布中選擇自己的出拳，
/// 與電腦隨機出的選項進行比拼。畫面包含對手與玩家
/// 的圖像、結果文字，以及重新開始的按鈕。
struct ContentView: View {
    /// 三種可能的出拳。
    enum Move: String, CaseIterable {
        case rock = "石頭"
        case paper = "布"
        case scissors = "剪刀"
        
        /// 對應到資源檔名。
        var imageName: String {
            switch self {
            case .rock: return "rock"
            case .paper: return "paper"
            case .scissors: return "scissors"
            }
        }
    }
    
    /// 玩家目前的選擇。
    @State private var playerChoice: Move? = nil
    /// 電腦目前的選擇。
    @State private var computerChoice: Move? = nil
    /// 比賽結果文字。
    @State private var resultText: String = "歡迎來到小王子的剪刀石頭布！"
    
    /// 執行一局遊戲。
    ///
    /// - Parameter playerMove: 玩家出的拳。
    private func play(playerMove: Move) {
        playerChoice = playerMove
        computerChoice = Move.allCases.randomElement()
        guard let computer = computerChoice else { return }
        
        // 判斷勝負
        if playerMove == computer {
            resultText = "平手！兩個宇宙中的靈魂想法一致呢✨"
        } else if (playerMove == .rock && computer == .scissors) ||
                    (playerMove == .paper && computer == .rock) ||
                    (playerMove == .scissors && computer == .paper) {
            resultText = "你贏了！小王子為你鼓掌"
        } else {
            resultText = "你輸了！別氣餒，再試一次吧"
        }
    }
    
    var body: some View {
        ZStack {
            // 背景顏色：淡藍色、營造宇宙夢幻感
            LinearGradient(gradient: Gradient(colors: [Color(red: 0.95, green: 0.97, blue: 1.0), Color(red: 0.85, green: 0.9, blue: 1.0)]), startPoint: .top, endPoint: .bottom)
                .edgesIgnoringSafeArea(.all)
            
            VStack(spacing: 20) {
                // 標題
                Text("小王子剪刀石頭布")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(Color(red: 0.35, green: 0.35, blue: 0.6))
                    .padding(.top, 40)
                
                Spacer()
                
                // 電腦出拳顯示
                VStack {
                    Text("對手的選擇")
                        .font(.headline)
                    if let computer = computerChoice {
                        Image(computer.imageName)
                            .resizable()
                            .scaledToFit()
                            .frame(width: 150, height: 150)
                            .padding(.bottom, 5)
                        Text(computer.rawValue)
                            .font(.subheadline)
                    } else {
                        Text("尚未出拳")
                            .font(.subheadline)
                            .italic()
                            .foregroundColor(.gray)
                    }
                }
                
                // 玩家出拳顯示
                VStack {
                    Text("你的選擇")
                        .font(.headline)
                    if let player = playerChoice {
                        Image(player.imageName)
                            .resizable()
                            .scaledToFit()
                            .frame(width: 150, height: 150)
                            .padding(.bottom, 5)
                        Text(player.rawValue)
                            .font(.subheadline)
                    } else {
                        Text("請選擇剪刀、石頭或布")
                            .font(.subheadline)
                            .italic()
                            .foregroundColor(.gray)
                    }
                }
                
                // 結果文字
                Text(resultText)
                    .font(.title2)
                    .multilineTextAlignment(.center)
                    .padding()
                    .foregroundColor(Color(red: 0.5, green: 0.2, blue: 0.6))
                
                // 出拳按鈕
                HStack(spacing: 30) {
                    ForEach(Move.allCases, id: \.self) { move in
                        Button(action: {
                            play(playerMove: move)
                        }) {
                            VStack {
                                Image(move.imageName)
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 70, height: 70)
                                Text(move.rawValue)
                                    .font(.caption)
                                    .foregroundColor(.primary)
                            }
                        }
                        .buttonStyle(PlainButtonStyle())
                    }
                }
                .padding(.bottom, 20)
                
                // 再玩一次按鈕
                if playerChoice != nil {
                    Button(action: {
                        playerChoice = nil
                        computerChoice = nil
                        resultText = "再來一局吧！小王子期待你的挑戰"
                    }) {
                        Text("再玩一次")
                            .font(.headline)
                            .padding()
                            .background(Color(red: 0.8, green: 0.85, blue: 1.0))
                            .cornerRadius(12)
                            .overlay(
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(Color(red: 0.6, green: 0.7, blue: 0.9), lineWidth: 1)
                            )
                    }
                    .padding(.bottom, 40)
                } else {
                    Spacer().frame(height: 60)
                }
            }
            .padding(.horizontal, 20)
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
