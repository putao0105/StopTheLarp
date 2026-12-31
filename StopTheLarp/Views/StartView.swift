import SwiftUI

struct StartView: View {
    let game: GameState
    @AppStorage("playerName") private var playerName = ""
    @AppStorage("soundOn") private var soundOn = true
    @AppStorage("seenReal") private var seenReal = false
    @AppStorage("seenHonest") private var seenHonest = false
    @AppStorage("seenGuide") private var seenGuide = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                Text("Stop\nthe Larp")
                    .font(.system(size: 60, weight: .black))
                    .lineSpacing(-8)
                    .padding(.top, 30)

                PeopleIntro()

                Text("你在班群說 SwiftUI 蠻簡單的。\n其實你不會。\n現在大家都來問你。")
                    .font(.title3)
                    .foregroundStyle(.secondary)

                VStack(spacing: 16) {
                    TextField("你在群組叫什麼", text: $playerName)
                        .font(.title3)
                        .submitLabel(.done)
                    Divider()
                    Toggle("訊息音效", isOn: $soundOn)
                }
                .padding(20)
                .background(Color(.secondarySystemGroupedBackground), in: .rect(cornerRadius: 20))

                VStack(spacing: 14) {
                    Button {
                        enter(finals: false)
                    } label: {
                        Text("從期中開始")
                            .font(.title3.bold())
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 8)
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(.red)

                    Button {
                        enter(finals: true)
                    } label: {
                        Text("直接從期末開始")
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 8)
                    }
                    .buttonStyle(.bordered)
                    .tint(.primary)

                    Button("larp 是什麼？怎麼玩？") {
                        seenGuide = false
                        enter(finals: false)
                    }
                    .tint(.red)
                }

                if seenReal || seenHonest {
                    Text("看過的結局 \((seenReal ? 1 : 0) + (seenHonest ? 1 : 0)) / 2")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
            }
            .padding(28)
            .frame(maxWidth: 560)
            .frame(maxWidth: .infinity)
        }
        .scrollDismissesKeyboard(.interactively)
    }

    private func enter(finals: Bool) {
        game.playerName = playerName.isEmpty ? "你" : playerName
        game.soundOn = soundOn
        game.startsAtFinals = finals
        if seenGuide {
            game.start()
        } else {
            game.screen = .guide
        }
    }
}

// 點頭貼，他們會自己介紹自己
struct PeopleIntro: View {
    @State private var selected = Person.naiwa

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack(spacing: 10) {
                ForEach([Person.naiwa, .shirui, .maoshen, .hao], id: \.self) { person in
                    Button {
                        withAnimation(.bouncy) {
                            selected = person
                        }
                    } label: {
                        Avatar(person: person, size: 64, blinks: true)
                            .scaleEffect(selected == person ? 1.1 : 0.85)
                            .opacity(selected == person ? 1 : 0.6)
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel(person.rawValue)
                }
            }
            VStack(alignment: .leading, spacing: 4) {
                Text(selected.rawValue)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                Text(selected.intro)
                    .padding(.horizontal, 14)
                    .padding(.vertical, 10)
                    .background(Color(.secondarySystemGroupedBackground), in: .rect(cornerRadius: 18))
            }
            .id(selected)
            .transition(.scale(scale: 0.8, anchor: .topLeading).combined(with: .opacity))
        }
        .sensoryFeedback(.selection, trigger: selected)
    }
}

#Preview {
    StartView(game: GameState())
}
