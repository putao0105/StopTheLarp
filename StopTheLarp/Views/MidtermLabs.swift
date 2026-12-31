import SwiftUI

// 期中五題的小抄，每一張都可以動手試

struct StackLab: View {
    @Binding var hasTried: Bool
    @State private var kind = "VStack"

    var body: some View {
        Text("VStack 上下排，HStack 左右排，ZStack 前後疊。\n\n換換看，找出能把字蓋在貓臉上的那個。")
        CodeText(code: "\(kind) {\n  貓\n  Text(\"本人\")\n}")
        Picker("排法", selection: $kind) {
            Text("VStack").tag("VStack")
            Text("HStack").tag("HStack")
            Text("ZStack").tag("ZStack")
        }
        .pickerStyle(.segmented)
        .onChange(of: kind) {
            if kind == "ZStack" { hasTried = true }
        }
        Group {
            if kind == "VStack" {
                VStack { cat; label }
            } else if kind == "HStack" {
                HStack { cat; label }
            } else {
                ZStack { cat; label }
            }
        }
        .frame(maxWidth: .infinity, minHeight: 170)
        .animation(.bouncy, value: kind)
    }

    private var cat: some View {
        Avatar(person: .maoshen, size: 120)
    }

    private var label: some View {
        Text("本人")
            .font(.title.bold())
            .foregroundStyle(.white)
            .padding(.horizontal, 12)
            .background(.red)
    }
}

struct ModifierLab: View {
    @Binding var hasTried: Bool
    @State private var paddingFirst = false

    var body: some View {
        Text("修飾器會照順序做。打開開關，看看 padding 先寫會怎樣。")
        CodeText(code: paddingFirst
                 ? "Text(\"開始\")\n  .padding(24)\n  .background(.yellow)"
                 : "Text(\"開始\")\n  .background(.yellow)\n  .padding(24)")
        Toggle("先寫 padding", isOn: $paddingFirst.animation(.bouncy))
            .onChange(of: paddingFirst) { hasTried = true }
        Group {
            if paddingFirst {
                Text("開始").padding(24).background(.yellow)
            } else {
                Text("開始").background(.yellow).padding(24)
            }
        }
        .font(.title.bold())
        .foregroundStyle(.black)
        .frame(maxWidth: .infinity, minHeight: 110)
    }
}

struct InterpolationLab: View {
    @Binding var hasTried: Bool
    @State private var name = "家豪"

    var body: some View {
        Text(verbatim: "引號裡的字會照著印。用 \\( ) 包起來，才會換成變數裡的東西。\n\n換個名字，看哪一行會跟著變。")
        CodeText(code: "var name = \"\(name)\"")
        HStack {
            ForEach(["家豪", "奶蛙", "貓"], id: \.self) { newName in
                Button(newName) {
                    name = newName
                    hasTried = true
                }
                .buttonStyle(.bordered)
            }
        }
        VStack(alignment: .leading, spacing: 6) {
            Text(verbatim: "Text(\"我叫 name\")")
                .font(.system(.footnote, design: .monospaced))
                .foregroundStyle(.secondary)
            Text("我叫 name")
                .font(.title2.bold())
            Text(verbatim: "Text(\"我叫 \\(name)\")")
                .font(.system(.footnote, design: .monospaced))
                .foregroundStyle(.secondary)
                .padding(.top, 10)
            Text("我叫 \(name)")
                .font(.title2.bold())
                .foregroundStyle(.red)
        }
    }
}

struct ConditionLab: View {
    @Binding var hasTried: Bool
    @State private var cans = 2

    var body: some View {
        Text("兩個等號 == 是在問「一不一樣」，一個等號 = 是把值放進去。\n\n把罐頭吃到剩 0 個。")
        CodeText(code: "if cans == 0 {\n  Text(\"快去買\")\n} else {\n  Text(\"還有 \\(cans) 罐\")\n}")
        Text("cans == 0 是 \(cans == 0 ? "true" : "false")")
            .font(.system(.title3, design: .monospaced))
        if cans == 0 {
            Text("快去買")
                .font(.largeTitle.bold())
                .foregroundStyle(.red)
        } else {
            Text("還有 \(cans) 罐")
                .font(.largeTitle.bold())
        }
        Button(cans == 0 ? "買 2 罐" : "吃一罐") {
            if cans == 0 {
                cans = 2
            } else {
                cans -= 1
            }
            if cans == 0 { hasTried = true }
        }
        .buttonStyle(.borderedProminent)
    }
}

struct ImageLab: View {
    @Binding var hasTried: Bool
    @State private var isResizable = false

    var body: some View {
        Text("圖片預設是原本的大小，frame 也改不了它。先寫 resizable()，它才肯縮放。\n\n打開開關試試。")
        CodeText(code: isResizable
                 ? "Image(systemName: \"cat.fill\")\n  .resizable()\n  .scaledToFit()\n  .frame(width: 140)"
                 : "Image(systemName: \"cat.fill\")\n  .frame(width: 140)")
        Toggle("加上 resizable()", isOn: $isResizable)
            .onChange(of: isResizable) { hasTried = true }
        Group {
            if isResizable {
                Image(systemName: "cat.fill")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 140, height: 140)
            } else {
                Image(systemName: "cat.fill")
                    .frame(width: 140, height: 140)
            }
        }
        .background(Color(.systemGray5))
        .frame(maxWidth: .infinity)
        Text("灰色方塊是 frame 的大小。貓沒有填滿，就是牠還不能縮放。")
            .font(.footnote)
            .foregroundStyle(.secondary)
    }
}
