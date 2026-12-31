import SwiftUI

struct MessageRow: View {
    let message: Message
    let playerName: String
    var showsName = true

    var body: some View {
        if let day = message.day {
            Text(day)
                .font(.footnote.bold())
                .foregroundStyle(.secondary)
                .padding(.vertical, 14)
        } else if let note = message.note {
            NoteCard(note: note)
        } else if message.person == .me {
            HStack {
                Spacer(minLength: 60)
                VStack(alignment: .trailing, spacing: 4) {
                    if showsName {
                        Text(playerName)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                    HStack(alignment: .bottom, spacing: 6) {
                        if message.readers > 0 {
                            ReadCount(readers: message.readers)
                        }
                        Text(message.text)
                            .foregroundStyle(Color(.systemBackground))
                            .padding(.horizontal, 14)
                            .padding(.vertical, 10)
                            .background(Color(.label), in: .rect(cornerRadius: 18))
                    }
                }
            }
        } else {
            HStack(alignment: .top, spacing: 10) {
                if showsName {
                    Avatar(person: message.person)
                } else {
                    Color.clear
                        .frame(width: 36, height: 1)
                }
                VStack(alignment: .leading, spacing: 4) {
                    if showsName {
                        Text(message.person.rawValue)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                    if let meme = message.meme {
                        MemeView(meme: meme)
                            .padding(.vertical, 4)
                    } else {
                        Text(message.text)
                            .padding(.horizontal, 14)
                            .padding(.vertical, 10)
                            .background(Color(.secondarySystemGroupedBackground), in: .rect(cornerRadius: 18))
                    }
                }
                Spacer(minLength: 40)
            }
        }
    }

}

// 已讀人數，一路往上跳，看了壓力很大
struct ReadCount: View {
    let readers: Int
    @State private var count = 0

    var body: some View {
        Text(readers == 1 ? "已讀" : "已讀 \(count)")
            .font(.caption2.monospacedDigit())
            .foregroundStyle(.secondary)
            .fixedSize()
            .contentTransition(.numericText())
            .opacity(count == 0 ? 0 : 1)
            .task {
                while count < readers, !Task.isCancelled {
                    try? await Task.sleep(for: .seconds(0.18))
                    withAnimation {
                        count = min(readers, count + Int.random(in: 1...9))
                    }
                }
            }
    }
}

// 梗圖
struct MemeView: View {
    let meme: Meme

    var body: some View {
        Image(meme.rawValue)
            .resizable()
            .scaledToFit()
            .frame(maxWidth: 240)
            .clipShape(.rect(cornerRadius: 14))
            .accessibilityLabel(meme.description)
    }
}

// 每題結束後的解說
struct NoteCard: View {
    let note: Note
    private var isRight: Bool { note.result == .right || note.result == .secondTry }

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Label(note.result.rawValue, systemImage: isRight ? "checkmark.circle.fill" : "info.circle.fill")
                .font(.headline)
                .foregroundStyle(isRight ? Color.teal : Color.primary)
            Text(note.answer)
                .font(.system(.callout, design: .monospaced).bold())
            Text(note.why)
                .font(.subheadline)
            HStack(alignment: .top, spacing: 8) {
                Avatar(person: .maoshen, size: 28)
                Text(note.hook)
                    .font(.subheadline.bold())
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(16)
        .background {
            RoundedRectangle(cornerRadius: 16)
                .strokeBorder(Color(.systemGray3), style: StrokeStyle(lineWidth: 1.5, dash: [6, 5]))
        }
        .padding(.vertical, 8)
    }
}
