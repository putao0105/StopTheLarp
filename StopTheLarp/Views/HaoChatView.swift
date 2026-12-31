import SwiftUI
import FoundationModels

// 結局之後可以跟家豪聊天，回覆由 iPhone 本機的 Apple Foundation Models 產生
struct HaoChatView: View {
    let model = SystemLanguageModel.default
    @State private var session = LanguageModelSession(instructions: """
        你在扮演一個大一學生，名字真的叫家豪，正在用手機跟同學私訊。
        背景：網路上會用「家豪」笑愛裝的人，常有人叫你表演打碟，但你從來不裝，不會就說不會。你穿黑色帽 T 只是因為冷。
        你不太會寫 SwiftUI，可是很想學。你想約大家明天一起改期末 app，所以有人問要不要一起，你會很開心地答應。
        對方是同一個群組的同學，你覺得他人不錯。
        規則：繁體中文，像傳訊息一樣口語，一次只回一句，最多 20 個字，句尾不加句號，不要自我介紹，不要用 markdown，不要說教。
        範例：
        「吃飽沒」→「還沒欸 你要吃什麼」
        「你會寫 api 嗎」→「不會 那是什麼」
        「期末完要幹嘛」→「睡覺啊」
        """)
    @State private var messages = [Message(person: .hao, text: "怎麼了")]
    @State private var input = ""
    @State private var isWaiting = false
    @State private var suggestions = ["你真的叫家豪喔", "被笑不會生氣嗎", "明天要一起改 app 嗎"]
    @Environment(\.dismiss) var dismiss

    var body: some View {
        NavigationStack {
            Group {
                if model.availability == .available {
                    chat
                } else {
                    ContentUnavailableView("家豪在睡覺", systemImage: "moon.zzz",
                                           description: Text("這個功能需要支援並開啟 Apple Intelligence 的裝置"))
                }
            }
            .navigationTitle("家豪")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("關閉") {
                        dismiss()
                    }
                }
            }
        }
    }

    private var chat: some View {
        VStack(spacing: 0) {
            ScrollView {
                VStack(spacing: 10) {
                    ForEach(messages) { message in
                        MessageRow(message: message, playerName: "你")
                    }
                    if isWaiting {
                        ProgressView()
                    }
                }
                .padding(16)
            }
            .defaultScrollAnchor(.bottom)

            ScrollView(.horizontal) {
                HStack {
                    ForEach(suggestions, id: \.self) { suggestion in
                        Button(suggestion) {
                            suggestions.removeAll { $0 == suggestion }
                            send(suggestion)
                        }
                        .buttonStyle(.bordered)
                        .tint(.primary)
                    }
                }
                .padding(.horizontal, 16)
            }
            .scrollIndicators(.hidden)
            .disabled(isWaiting)

            HStack {
                TextField("傳訊息", text: $input)
                    .textFieldStyle(.roundedBorder)
                Button("傳送") {
                    send(input)
                    input = ""
                }
                .disabled(input.isEmpty || isWaiting)
            }
            .padding(16)
        }
        .background(Color(.systemGroupedBackground))
    }

    private func send(_ text: String) {
        messages.append(Message(person: .me, text: text))
        isWaiting = true
        Task {
            do {
                let response = try await session.respond(to: text)
                messages.append(Message(person: .hao, text: response.content))
            } catch {
                messages.append(Message(person: .hao, text: "這個我不會回欸"))
            }
            isWaiting = false
        }
    }
}
