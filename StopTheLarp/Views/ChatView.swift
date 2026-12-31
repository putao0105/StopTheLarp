import SwiftUI

struct ChatView: View {
    @Bindable var game: GameState
    @Environment(\.colorScheme) private var colorScheme
    @State private var reviewTopic: Topic?   // 考試時想再看一次小抄

    var body: some View {
        VStack(spacing: 0) {
            header
            Divider()
            messageList
            Divider()
            bottomArea
        }
        .background(Color(.systemGroupedBackground))
        .environment(\.colorScheme, game.chatPerson == nil ? colorScheme : .dark)   // 半夜的私訊是暗的
        .animation(.easeInOut(duration: 0.8), value: game.chatPerson)
        .sheet(item: $game.lookupTopic, onDismiss: { game.finishLookup() }) { topic in
            CheatSheetView(topic: topic)
        }
        .sheet(item: $reviewTopic) { topic in
            CheatSheetView(topic: topic, mustTry: false)
        }
        .alert("真的要承認？", isPresented: $game.showConfessAlert) {
            Button("承認", role: .destructive) {
                game.confess()
            }
            Button("再撐一下", role: .cancel) { }
        } message: {
            Text("群組裡 67 個人都會看到")
        }
    }

    private var header: some View {
        HStack {
            VStack(alignment: .leading, spacing: 2) {
                Text(game.chatPerson?.rawValue ?? (game.isMidterm ? "期中互助會 (67)" : "期末互助會 (67)"))
                    .font(.headline)
                Text(subtitle)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            Spacer()
            if game.chatPerson == nil {
                StopButton(urgency: game.urgency, shakeCount: game.shakeCount) {
                    game.pressStopButton()
                }
            }
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 10)
    }

    // 有人在打字就顯示他，不然顯示進度
    private var subtitle: String {
        if let person = game.typingPerson {
            return "\(person.rawValue) 正在輸入…"
        }
        if game.chatPerson != nil {
            return "私訊"
        }
        let number = min(game.questionIndex - game.firstIndex + 1, game.total)
        return "第 \(number) / \(game.total) 題・答對 \(game.skill)"
    }

    private var messageList: some View {
        ScrollViewReader { proxy in
            ScrollView {
                VStack(spacing: 10) {
                    ForEach(Array(game.messages.enumerated()), id: \.element.id) { index, message in
                        MessageRow(message: message, playerName: game.playerName, showsName: showsName(at: index))
                            .transition(.scale(scale: 0.8, anchor: message.person == .me ? .bottomTrailing : .bottomLeading)
                                .combined(with: .opacity))
                    }
                    Color.clear
                        .frame(height: 1)
                        .id("bottom")
                }
                .padding(16)
                .frame(maxWidth: 700)
                .frame(maxWidth: .infinity)
                .animation(.spring(duration: 0.3), value: game.messages.count)
            }
            .defaultScrollAnchor(.bottom, for: .sizeChanges)
            .contentShape(.rect)
            .onTapGesture {
                game.hurry()
            }
            .onChange(of: game.messages.count) {
                withAnimation {
                    proxy.scrollTo("bottom", anchor: .bottom)
                }
            }
            .onChange(of: game.waitingForNext) {
                withAnimation {
                    proxy.scrollTo("bottom", anchor: .bottom)
                }
            }
            .onChange(of: game.replies.isEmpty) {
                withAnimation {
                    proxy.scrollTo("bottom", anchor: .bottom)
                }
            }
            .onChange(of: game.testQuestion == nil) {
                withAnimation {
                    proxy.scrollTo("bottom", anchor: .bottom)
                }
            }
            .onChange(of: game.currentQuestion == nil) {
                withAnimation {
                    proxy.scrollTo("bottom", anchor: .bottom)
                }
            }
        }
    }

    // 同一個人連續傳訊息時，只有第一則顯示名字和大頭貼
    private func showsName(at index: Int) -> Bool {
        if index == 0 { return true }
        let last = game.messages[index - 1]
        return last.person != game.messages[index].person || last.day != nil || last.note != nil
    }

    private var bottomArea: some View {
        VStack(spacing: 10) {
            if let question = game.currentQuestion {
                let hasLearned = game.learned.contains(question.topic)
                ChoiceButton(text: question.bluff, systemImage: "theatermasks", hint: "亂掰") {
                    game.choose(.bluff)
                }
                ChoiceButton(text: hasLearned ? question.knownText : question.stall,
                             systemImage: hasLearned ? "lightbulb" : "magnifyingglass",
                             hint: hasLearned ? "直接回答" : "偷查") {
                    game.choose(.answer)
                }
                ChoiceButton(text: question.honest, systemImage: "hand.raised", hint: "說不會") {
                    game.choose(.honest)
                }
            } else if let question = game.testQuestion {
                HStack {
                    Text(question.title)
                        .font(.subheadline.bold())
                    Spacer()
                    if question.seconds == nil {
                        Button("再看一次小抄") {
                            reviewTopic = question.topic
                        }
                        .font(.subheadline)
                        .tint(.primary)
                        .underline()
                    }
                }
                .padding(.horizontal, 4)
                if let timeLeft = game.timeLeft {
                    Text("\(timeLeft)")
                        .font(.title.bold().monospacedDigit())
                        .foregroundStyle(timeLeft <= 5 ? Color.red : Color.primary)
                        .contentTransition(.numericText(countsDown: true))
                        .animation(.default, value: timeLeft)
                }
                if let hint = game.hint {
                    Label(hint, systemImage: "lightbulb")
                        .font(.subheadline)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.horizontal, 4)
                }
                ForEach(game.testOptions, id: \.self) { option in
                    ChoiceButton(text: option, isCode: true) {
                        game.submit(option)
                    }
                }
            } else if !game.replies.isEmpty {
                ForEach(game.replies) { reply in
                    ChoiceButton(text: reply.text) {
                        game.choose(reply)
                    }
                }
            } else if game.waitingForNext {
                Button {
                    game.next()
                } label: {
                    Text("繼續")
                        .font(.headline)
                        .foregroundStyle(Color(.systemBackground))
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 8)
                }
                .buttonStyle(.borderedProminent)
                .tint(.primary.opacity(0.85))
            } else if game.canFinish {
                Button {
                    game.screen = .ending
                } label: {
                    Text("離開群組")
                        .font(.headline)
                        .foregroundStyle(Color(.systemBackground))
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 8)
                }
                .buttonStyle(.borderedProminent)
                .tint(.primary.opacity(0.85))
            } else {
                Text(game.waitingForButton ? "右上角那顆按鈕還在" : "點一下畫面可以快轉")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .frame(maxWidth: .infinity, minHeight: 44)
            }
        }
        .padding(16)
        .frame(maxWidth: 700)
        .dynamicTypeSize(...DynamicTypeSize.accessibility1)
        .animation(.easeOut(duration: 0.25), value: game.currentQuestion == nil)
        .animation(.easeOut(duration: 0.25), value: game.testQuestion == nil)
        .animation(.easeOut(duration: 0.25), value: game.replies.isEmpty)
        .sensoryFeedback(trigger: game.results.count) {
            let isRight = game.lastResult == .right || game.lastResult == .secondTry
            return isRight ? .success : .warning
        }
    }
}

struct ChoiceButton: View {
    let text: String
    var systemImage: String? = nil
    var hint = ""
    var isCode = false
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack {
                Text(text)
                    .font(isCode ? .system(.subheadline, design: .monospaced) : .body)
                    .multilineTextAlignment(.leading)
                Spacer()
                if let systemImage {
                    Label(hint, systemImage: systemImage)
                        .font(.caption.bold())
                        .foregroundStyle(.secondary)
                        .fixedSize()
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 13)
            .background(Color(.secondarySystemGroupedBackground), in: .rect(cornerRadius: 16))
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    @Previewable @State var game = GameState()
    ChatView(game: game)
        .onAppear { game.start() }
}
