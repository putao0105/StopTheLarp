import SwiftUI

// 用 if else 切換畫面：開始 → 說明 → 聊天室 → 結局
struct ContentView: View {
    @State private var game = GameState()

    var body: some View {
        ZStack {
            Color(.systemGroupedBackground)
                .ignoresSafeArea()

            if game.screen == .start {
                StartView(game: game)
                    .transition(.opacity)
            } else if game.screen == .guide {
                GuideView(game: game)
                    .transition(.asymmetric(insertion: .move(edge: .trailing), removal: .move(edge: .leading)))
            } else if game.screen == .chat {
                ChatView(game: game)
                    .transition(.asymmetric(insertion: .move(edge: .trailing), removal: .move(edge: .leading)))
            } else {
                EndingView(game: game)
                    .transition(.opacity)
            }
        }
        .animation(.easeInOut(duration: 0.4), value: game.screen)
    }
}

#Preview {
    ContentView()
}
