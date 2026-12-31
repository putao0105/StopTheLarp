import Foundation

// 聊天室裡的人
enum Person: String {
    case me
    case hao = "家豪"
    case naiwa = "奶蛙"
    case shirui = "屎瑞克"
    case maoshen = "貓神"
}

// 首頁點頭貼時的自我介紹
extension Person {
    var intro: String {
        switch self {
        case .me: ""
        case .hao: "大家叫別人家豪 是笑他愛裝\n我是真的叫家豪 我不會打碟"
        case .naiwa: "哈哈哈哈哈\n看到有人在裝 我就會打 larp"
        case .shirui: "我只想一個人待著\n不要 tag 我 我已讀了"
        case .maoshen: "準備進行一個投餵\nㄎㄎㄎㄎ 抱歉 貓踩到鍵盤"
        }
    }
}

// 群組裡會出現的梗圖，rawValue 是 Assets 的圖片名稱
enum Meme: String {
    case know = "meme_know"
    case who = "meme_who"
    case iq = "meme_iq"
    case son = "meme_son"

    var description: String {
        switch self {
        case .know: "梗圖：Does he know?"
        case .who: "梗圖：Who is this?"
        case .iq: "梗圖：烏鴉，An IQ too high?"
        case .son: "梗圖：son 😭"
        }
    }
}

// 一句台詞
struct Line {
    let person: Person
    let text: String
    var meme: Meme? = nil
}

// 畫面上的一則訊息（day 不是 nil 時，代表「星期幾」的分隔線）
struct Message: Identifiable {
    let id = UUID()
    let person: Person
    let text: String
    var day: String? = nil
    var note: Note? = nil
    var meme: Meme? = nil
    var readers = 0     // 自己傳的訊息：群組有 66 個人會讀，私訊只有 1 個
}

// 不考試的對話：玩家選一句要怎麼回
struct Reply: Identifiable {
    let id = UUID()
    let text: String
    var larp = 0
    let lines: [Line]
}

// 晚上有人私訊你
struct Night {
    let person: Person
    let time: String
    let lines: [Line]
    let replies: [Reply]
}

// 每題結束後的解說卡
struct Note {
    let result: Outcome
    let answer: String
    let why: String
    let hook: String
}

enum Outcome: String {
    case right = "答對了"
    case secondTry = "第二次答對了"
    case wrong = "答錯了"
    case late = "太慢了"
    case bluffed = "你剛剛在亂掰"
    case admitted = "你說了不會"
}

// 可以偷查的主題
enum Topic: String, Identifiable, CaseIterable {
    case stack = "VStack HStack ZStack"
    case modifier = "修飾器的順序"
    case interpolation = "文字裡放變數"
    case condition = "if 和 =="
    case image = "Image 縮放"
    case state = "@State"
    case binding = "$ 和 Binding"
    case animation = "animation"
    case optional = "optional"
    case sheet = "sheet 和 dismiss"
    case list = "ForEach"

    var id: String { rawValue }
}

// 玩家的三種選擇
enum ChoiceKind {
    case bluff   // 繼續裝
    case answer  // 去查，或查過了直接回
    case honest  // 承認不會
}

// 同學問的一題
struct Question {
    let day: String
    let topic: Topic
    let title: String   // 用一句白話說這題在問什麼
    let why: String     // 為什麼答案是這個
    let hook: String    // 貓神的記法
    let hint: String    // 第一次答錯時的提示
    let opening: [Line]

    let bluff: String
    let bluffReplies: [Line]
    var later: [Line] = []        // 亂掰的話，隔天會回來找你
    var thanks: [Line] = []       // 答對的話，隔天會來道謝

    let stall: String             // 偷查前的藉口
    var knownText = "丟上來 我看看"  // 之前查過同一個主題時用
    let test: [Line]              // 查完回來，同學會追問
    let options: [String]         // 第一個是對的，顯示時會打亂
    let rightReplies: [Line]
    let wrongReplies: [Line]
    var seconds: Int? = nil       // 有值就會倒數
    var tooLate: [Line] = []      // 倒數結束還沒回

    let honest: String
    let honestReplies: [Line]
}

// 給結局折線圖用的紀錄
struct Record: Identifiable {
    let id = UUID()
    let step: Int
    let larp: Int
    let skill: Int
}
