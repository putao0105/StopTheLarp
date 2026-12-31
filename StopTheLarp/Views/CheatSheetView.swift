import SwiftUI

// 「偷查」時從下面滑出來的小抄，每一頁都有一個可以動手試的小東西
struct CheatSheetView: View {
    let topic: Topic
    var mustTry = true   // 第一次查要動手試過才能離開
    @Environment(\.dismiss) var dismiss
    @State private var hasTried = false   // 動手試過才能按「回去群組」

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                Text(topic.rawValue)
                    .font(.largeTitle.bold())

                if topic == .stack {
                    StackLab(hasTried: $hasTried)
                } else if topic == .modifier {
                    ModifierLab(hasTried: $hasTried)
                } else if topic == .interpolation {
                    InterpolationLab(hasTried: $hasTried)
                } else if topic == .condition {
                    ConditionLab(hasTried: $hasTried)
                } else if topic == .image {
                    ImageLab(hasTried: $hasTried)
                } else if topic == .state {
                    StateLab(hasTried: $hasTried)
                } else if topic == .binding {
                    BindingLab(hasTried: $hasTried)
                } else if topic == .animation {
                    AnimationLab(hasTried: $hasTried)
                } else if topic == .optional {
                    OptionalLab(hasTried: $hasTried)
                } else if topic == .sheet {
                    SheetLab(hasTried: $hasTried)
                } else {
                    ListLab(hasTried: $hasTried)
                }

                Button {
                    dismiss()
                } label: {
                    Text(!mustTry ? "關閉" : (hasTried ? "好 回去群組" : "先動手試一次"))
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 8)
                }
                .buttonStyle(.borderedProminent)
                .tint(.red)
                .disabled(mustTry && !hasTried)

                Text("匿名好心人的筆記，共 67 頁")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                    .frame(maxWidth: .infinity)
            }
            .padding(24)
        }
        .tint(.red)
        .presentationDetents([.large])
        .interactiveDismissDisabled(mustTry && !hasTried)
    }
}

struct CodeText: View {
    let code: String

    var body: some View {
        Text(code)
            .font(.system(.callout, design: .monospaced))
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(16)
            .background(Color(.systemGray6), in: .rect(cornerRadius: 14))
    }
}

struct StateLab: View {
    @Binding var hasTried: Bool
    @State private var hasState = false
    @State private var count = 0
    @State private var showError = false

    var body: some View {
        Text("var 是可以改的資料，let 是固定不變的。畫面上會變的，就在 var 前面加 @State。\n\n先按 +1，再把開關打開試一次。")
        CodeText(code: "\(hasState ? "@State private " : "")var count = \(count)\n\nButton(\"+1\") { count += 1 }")
        Toggle("加上 @State", isOn: $hasState)
        HStack {
            Text("\(count)")
                .font(.system(size: 60, weight: .bold))
                .contentTransition(.numericText())
            Spacer()
            Button("+1") {
                if hasState {
                    withAnimation { count += 1 }
                    hasTried = true
                } else {
                    showError = true
                }
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)
        }
        if showError && !hasState {
            Text("'self' is immutable：沒加 @State，不能改")
                .font(.footnote)
                .foregroundStyle(.red)
        }
    }
}

struct BindingLab: View {
    @Binding var hasTried: Bool
    @State private var volume = 0.3

    var body: some View {
        Text("$volume 是把 volume 借給 Slider，讓它可以改。只寫 volume 是只給它看。Toggle 開關也一樣。\n\n這兩條借的是同一個 volume，拉其中一條試試。")
        CodeText(code: "Slider(value: $volume)\nToggle(\"燈\", isOn: $isOn)")
        Text("$ 直接寫在名字前面，不加引號。")
            .font(.subheadline.bold())
        VolumeSlider(title: "碗", value: $volume)
        VolumeSlider(title: "盤子", value: $volume)
        Text("volume = \(volume.formatted(.number.precision(.fractionLength(2))))")
            .font(.system(.title3, design: .monospaced))
            .onChange(of: volume) { hasTried = true }
    }
}

// 自己不存資料，用 @Binding 改別人的
struct VolumeSlider: View {
    let title: String
    @Binding var value: Double

    var body: some View {
        HStack {
            Text(title)
                .frame(width: 50, alignment: .leading)
            Slider(value: $value)
        }
    }
}

struct AnimationLab: View {
    @Binding var hasTried: Bool
    @State private var isRight = false
    @State private var watchesValue = false

    var body: some View {
        Text("value 要放「會變的那個變數」，不是移動的距離。這裡是 isRight，別人的程式可能叫 moved。\n\n先按「移動」，再打開開關按一次。")
        CodeText(code: "Circle()\n  .offset(x: isRight ? 200 : 0)\n  .animation(.bouncy, value: \(watchesValue ? "isRight" : "0"))")
        Toggle("value 放 isRight", isOn: $watchesValue)
        Circle()
            .fill(.red)
            .frame(width: 50, height: 50)
            .offset(x: isRight ? 200 : 0)
            .animation(watchesValue ? .bouncy(duration: 0.8) : nil, value: isRight)
            .frame(maxWidth: .infinity, alignment: .leading)
        Button("移動") {
            isRight.toggle()
            if watchesValue { hasTried = true }
        }
        .buttonStyle(.borderedProminent)
    }
}

struct OptionalLab: View {
    @Binding var hasTried: Bool
    @State private var food: String?

    var body: some View {
        Text("宵夜可能有，也可能沒有。沒有的時候就是 nil。\n\nif let 的意思是：如果有東西，就拿出來用。這裡的 let 只是幫拿出來的東西取名字。")
        CodeText(code: "if let food {\n  Text(food)\n} else {\n  Text(\"沒東西吃\")\n}")
        if let food {
            Text(food)
                .font(.largeTitle.bold())
        } else {
            Text("沒東西吃")
                .font(.largeTitle.bold())
                .foregroundStyle(.secondary)
        }
        Button(food == nil ? "買鹹酥雞" : "吃掉") {
            hasTried = true
            if food == nil {
                food = "鹹酥雞"
            } else {
                food = nil
            }
        }
        .buttonStyle(.borderedProminent)
        Text("如果寫 food!，沒東西吃的那一刻 app 就會閃退。")
            .font(.subheadline.bold())
    }
}

struct SheetLab: View {
    @Binding var hasTried: Bool
    @State private var show = false

    var body: some View {
        Text("show 變成 true，sheet 就滑出來。滑出來後按「關掉」，那顆按鈕裡寫的就是 dismiss()，意思是「退下」。")
        CodeText(code: """
            .sheet(isPresented: $show) {
              SmallSheet()
            }

            // SmallSheet 裡面
            @Environment(\\.dismiss) var dismiss
            Button("關掉") { dismiss() }
            """)
        Text("show = \(show ? "true" : "false")")
            .font(.system(.title3, design: .monospaced))
        Button("show = true") {
            show = true
        }
        .buttonStyle(.borderedProminent)
        .sheet(isPresented: $show, onDismiss: { hasTried = true }) {
            SmallSheet()
        }
    }
}

struct SmallSheet: View {
    @Environment(\.dismiss) var dismiss

    var body: some View {
        VStack(spacing: 20) {
            Text("滑出來了")
                .font(.title.bold())
            Button("關掉") {
                dismiss()
            }
            .buttonStyle(.borderedProminent)
        }
        .tint(.red)
        .presentationDetents([.height(220)])
    }
}

struct ListLab: View {
    @Binding var hasTried: Bool
    @State private var count = 3
    let cans = ["鮪魚", "雞肉", "鮭魚", "牛肉", "白身魚", "南瓜雞", "鴨肉", "干貝"]

    var body: some View {
        Text("罐頭再多，ForEach 都只要寫一次。按 + 多加幾個。")
        CodeText(code: "ForEach(cans, id: \\.self) { can in\n  Text(can)\n}")
        Stepper("cans 有 \(count) 罐", value: $count.animation(), in: 1...cans.count)
            .onChange(of: count) { hasTried = true }
        ForEach(cans.prefix(count), id: \.self) { can in
            Text(can)
                .font(.headline)
        }
        Text("畫面裡不能直接寫 for 迴圈，要用 ForEach。")
            .font(.footnote)
            .foregroundStyle(.secondary)
    }
}

#Preview {
    CheatSheetView(topic: .state)
}
