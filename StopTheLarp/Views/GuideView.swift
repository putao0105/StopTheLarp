import SwiftUI

// 開場說明：用 TabView 的 page 樣式左右滑動
struct GuideView: View {
    let game: GameState
    @AppStorage("seenGuide") private var seenGuide = false
    @State private var page = 0

    var body: some View {
        VStack(spacing: 16) {
            HStack {
                Spacer()
                Button("跳過") {
                    finish()
                }
                .foregroundStyle(.secondary)
            }

            TabView(selection: $page) {
                LarpPage().tag(0)
                RulesPage().tag(1)
            }
            .tabViewStyle(.page(indexDisplayMode: .always))
            .indexViewStyle(.page(backgroundDisplayMode: .always))

            Button {
                if page < 1 {
                    withAnimation { page += 1 }
                } else {
                    finish()
                }
            } label: {
                Text(page < 1 ? "下一頁" : "進入群組")
                    .font(.title3.bold())
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 8)
            }
            .buttonStyle(.borderedProminent)
            .tint(.red)
        }
        .padding(24)
        .frame(maxWidth: 560)
    }

    private func finish() {
        seenGuide = true
        game.start()
    }
}

struct LarpPage: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 22) {
                Text("larp")
                    .font(.system(size: 64, weight: .black))
                Text("網路用語，意思是「在演」。\n明明不會，卻裝得很會。")
                    .font(.title3)

                VStack(spacing: 10) {
                    MessageRow(message: Message(person: .shirui, text: "他說他三天就能寫一個 app"), playerName: "")
                    MessageRow(message: Message(person: .naiwa, text: "larp"), playerName: "")
                }

                Text("原本是 Live Action Role-Play，真人角色扮演：穿上盔甲，去森林裡演騎士。後來大家拿來笑那些沒穿盔甲、但也在演的人。")
                    .foregroundStyle(.secondary)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.bottom, 50)
        }
    }
}

struct RulesPage: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                Text("撐到期末")
                    .font(.largeTitle.bold())
                Text("期中問 5 題，期末再問 9 題。每次你可以：")
                    .font(.title3)

                RuleRow(systemImage: "theatermasks", title: "亂掰", text: "很快，但會越來越像在裝。")
                RuleRow(systemImage: "magnifyingglass", title: "偷查", text: "先看匿名好心人的小抄，回來自己選答案。答錯會給提示，可以再試一次。")
                RuleRow(systemImage: "hand.raised", title: "說不會", text: "這題沒分，但沒有人會怪你。")

                HStack {
                    StopButton(urgency: 1, shakeCount: 0) { }
                        .allowsHitTesting(false)
                    Spacer()
                }
                .padding(.top, 8)
                Text("這顆一直在右上角，按了就是跟全群承認你在裝。\n\n你真的會越多，它就越淡。答對 9 題，看看它會怎樣。\n（直接從期末開始的話，是 6 題。）")
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.horizontal, 6)
            .padding(.bottom, 50)
        }
    }
}

struct RuleRow: View {
    let systemImage: String
    let title: String
    let text: String

    var body: some View {
        HStack(alignment: .top, spacing: 14) {
            Image(systemName: systemImage)
                .font(.title3)
                .frame(width: 36)
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.headline)
                Text(text)
                    .foregroundStyle(.secondary)
            }
        }
    }
}

#Preview {
    GuideView(game: GameState())
}
