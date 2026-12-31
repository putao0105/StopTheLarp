import SwiftUI
import Charts

struct EndingView: View {
    let game: GameState
    @AppStorage("seenReal") private var seenReal = false
    @AppStorage("seenHonest") private var seenHonest = false
    @State private var showHao = false
    @State private var reviewTopic: Topic?

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 26) {
                Text("這幾天")
                    .font(.system(size: 48, weight: .black))
                    .padding(.top, 40)

                Text(explanation)
                    .font(.title3)

                Chart {
                    ForEach(game.records) { record in
                        LineMark(x: .value("第幾題", record.step), y: .value("數值", record.larp))
                            .foregroundStyle(by: .value("種類", "在裝"))
                    }
                    ForEach(game.records) { record in
                        LineMark(x: .value("第幾題", record.step), y: .value("數值", record.skill))
                            .foregroundStyle(by: .value("種類", "真的會"))
                    }
                }
                .chartForegroundStyleScale(["在裝": Color.red, "真的會": Color.teal])
                .chartYScale(domain: 0...100)
                .chartXAxis(.hidden)
                .frame(height: 220)

                if !bluffs.isEmpty {
                    VStack(alignment: .leading, spacing: 10) {
                        Text("你的亂掰語錄")
                            .font(.title2.bold())
                        ForEach(bluffs, id: \.self) { bluff in
                            Text("「\(bluff)」")
                                .font(.title3)
                        }
                    }
                }

                Text("答對 \(game.skill) / \(game.total)")
                    .font(.title2.bold())

                VStack(spacing: 0) {
                    ForEach(game.firstIndex..<StoryData.questions.count, id: \.self) { index in
                        AnswerRow(question: StoryData.questions[index],
                                  result: game.results[index]) {
                            reviewTopic = StoryData.questions[index].topic
                        }
                        Divider()
                    }
                }

                Button {
                    showHao = true
                } label: {
                    Text("私訊家豪")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 8)
                }
                .buttonStyle(.bordered)
                .tint(.primary)

                Button {
                    game.screen = .start
                } label: {
                    Text("再玩一次")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 8)
                }
                .buttonStyle(.borderedProminent)
                .tint(.red)
            }
            .padding(28)
            .frame(maxWidth: 560)
            .frame(maxWidth: .infinity)
        }
        .onAppear {
            if game.ending == .real {
                seenReal = true
            } else {
                seenHonest = true
            }
        }
        .sheet(item: $reviewTopic) { topic in
            CheatSheetView(topic: topic, mustTry: false)
        }
        .sheet(isPresented: $showHao) {
            HaoChatView()
        }
    }

    // 這次選了亂掰的那幾句
    private var bluffs: [String] {
        StoryData.questions.indices
            .filter { game.results[$0] == .bluffed }
            .map { StoryData.questions[$0].bluff }
    }

    private var explanation: String {
        if game.ending == .real {
            return "按鈕沒反應，因為你已經沒有在裝了。\n為了不被拆穿，你把它學會了。"
        } else {
            return "你一說不會，大家才敢說。\n原來一開始就有人在講實話了。"
        }
    }
}

// 一題一列，點開看解說
struct AnswerRow: View {
    let question: Question
    let result: Outcome?
    let openCheatSheet: () -> Void
    private var isRight: Bool { result == .right || result == .secondTry }

    var body: some View {
        DisclosureGroup {
            VStack(alignment: .leading, spacing: 10) {
                Text(question.options[0])
                    .font(.system(.callout, design: .monospaced).bold())
                Text(question.why)
                    .font(.subheadline)
                Button("打開小抄", action: openCheatSheet)
                    .font(.subheadline.bold())
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.bottom, 14)
        } label: {
            HStack {
                Image(systemName: isRight ? "checkmark.circle.fill" : "circle")
                    .foregroundStyle(isRight ? Color.teal : Color.secondary)
                Text(question.title)
                    .foregroundStyle(Color(.label))
                    .multilineTextAlignment(.leading)
            }
            .padding(.vertical, 12)
        }
        .tint(.red)
    }
}
