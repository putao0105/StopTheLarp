import SwiftUI
import Accessibility

enum Screen {
    case start, guide, chat, ending
}

enum Ending {
    case real    // 裝到真的會了
    case honest  // 按下按鈕承認
}

// 遊戲邏輯都放這裡，View 只負責畫面
@MainActor
@Observable
class GameState {
    var screen = Screen.start
    var playerName = ""
    var messages: [Message] = []
    var typingPerson: Person?
    var currentQuestion: Question?
    var lookupTopic: Topic?
    var testQuestion: Question?      // 正在被考的那一題
    var testOptions: [String] = []
    var timeLeft: Int?
    var hint: String?                // 答錯一次後的提示
    private var hasRetried = false
    var learned: [Topic] = []
    var larp = 60
    var skill = 0
    var records: [Record] = []
    var ending: Ending?
    var canFinish = false
    var showConfessAlert = false
    var waitingForButton = false
    var waitingForNext = false       // 等玩家看完解說
    var results: [Int: Outcome] = [:]   // 第幾題的結果
    var lastResult: Outcome?
    var replies: [Reply] = []        // 不考試的時候，可以選的回覆
    var chatPerson: Person?          // 有值就是在私訊，沒有就是在群組
    private var afterReply: (() async throws -> Void)?
    private var isHurrying = false   // 點一下畫面，這句就不用等
    var shakeCount = 0
    var soundOn = true

    private(set) var questionIndex = 0
    private var isConfessing = false
    private var story: Task<Void, Never>?
    private let sound = SoundPlayer()

    // 期中五題，期末九題。玩過的人可以直接從期末開始
    var startsAtFinals = false
    var firstIndex: Int { startsAtFinals ? StoryData.midterm.count : 0 }
    var total: Int { StoryData.questions.count - firstIndex }
    var isMidterm: Bool { questionIndex < StoryData.midterm.count }

    // 答對大約三分之二，就不算裝了
    var passCount: Int { startsAtFinals ? 6 : 9 }
    var isReal: Bool { skill >= passCount }

    // 按鈕有多紅：越會就越淡，被抓包時又整顆變紅
    var urgency: Double {
        if isConfessing {
            return 0
        }
        if waitingForButton && !isReal {
            return 1
        }
        return max(0, 1 - Double(skill) / Double(passCount))
    }

    // MARK: - 流程

    func start() {
        story?.cancel()
        messages = []
        typingPerson = nil
        currentQuestion = nil
        lookupTopic = nil
        endTest()
        learned = []
        larp = 60
        skill = 0
        records = [Record(step: 0, larp: 60, skill: 0)]
        ending = nil
        canFinish = false
        showConfessAlert = false
        waitingForButton = false
        waitingForNext = false
        results = [:]
        lastResult = nil
        replies = []
        chatPerson = nil
        afterReply = nil
        isConfessing = false
        shakeCount = 0
        questionIndex = firstIndex
        screen = .chat

        messages.append(Message(person: .me, text: "", day: StoryData.questions[questionIndex].day))
        run {
            try await self.say(self.startsAtFinals ? StoryData.intro : StoryData.midtermIntro)
            try await self.ask()
        }
    }

    func choose(_ kind: ChoiceKind) {
        guard let question = currentQuestion else { return }
        currentQuestion = nil

        if kind == .bluff {
            larp = min(100, larp + 10)
            finish(question, myText: question.bluff, replies: question.bluffReplies, result: .bluffed)
        } else if kind == .honest {
            larp = max(0, larp - 5)
            finish(question, myText: question.honest, replies: question.honestReplies, result: .admitted)
        } else if learned.contains(question.topic) {
            send(question.knownText)
            startTest(question)
        } else {
            send(question.stall)
            lookupTopic = question.topic
        }
    }

    // 小抄關掉之後，同學會追問，這次要自己選答案
    func finishLookup() {
        guard !isConfessing else { return }
        let question = StoryData.questions[questionIndex]
        if !learned.contains(question.topic) {
            learned.append(question.topic)
        }
        startTest(question)
    }

    func submit(_ option: String) {
        guard let question = testQuestion else { return }
        endTest()

        if option == question.options[0] {
            skill += 1
            larp = max(0, larp - (hasRetried ? 6 : 12))
            finish(question, myText: option, replies: question.rightReplies, result: hasRetried ? .secondTry : .right)
        } else if !hasRetried {
            // 第一次答錯：給提示，拿掉錯的選項再試一次
            hasRetried = true
            larp = min(100, larp + 5)
            let left = question.options.filter { $0 != option }.shuffled()
            send(option)
            run {
                try await self.say(question.wrongReplies)
                try await Task.sleep(for: .seconds(0.5))
                self.hint = question.hint
                self.testOptions = left
                self.testQuestion = question
            }
        } else {
            larp = min(100, larp + 5)
            finish(question, myText: option, replies: [StoryData.wrongTwice[questionIndex % StoryData.wrongTwice.count]], result: .wrong)
        }
    }

    // 看完解說，按「下一題」
    func next() {
        guard waitingForNext else { return }
        waitingForNext = false
        let today = StoryData.questions[questionIndex].day
        questionIndex += 1
        let isNewDay = questionIndex < StoryData.questions.count && StoryData.questions[questionIndex].day != today
        run {
            if isNewDay, let night = StoryData.midtermNights[today] ?? StoryData.finalNights[today] {
                try await self.play(night)
            } else {
                try await self.ask()
            }
        }
    }

    // 選一句回覆，對方講完之後再接下一段
    func choose(_ reply: Reply) {
        guard let next = afterReply else { return }
        replies = []
        afterReply = nil
        larp = min(100, max(0, larp + reply.larp))
        send(reply.text)
        run {
            try await self.say(reply.lines)
            try await next()
        }
    }

    // 點畫面快轉
    func hurry() {
        isHurrying = true
    }

    // 右上角那顆按鈕
    func pressStopButton() {
        guard ending == nil, !isConfessing, chatPerson == nil, replies.isEmpty else { return }

        if isReal {
            // 沒有 larp 可以 stop 了，按鈕只會晃一下
            shakeCount += 1
            if waitingForButton {
                waitingForButton = false
                run {
                    try await Task.sleep(for: .seconds(1.6))
                    try await self.say(StoryData.realOutro)
                    try await self.pause(1.2)
                    self.messages.append(Message(person: .me, text: "", day: "星期四"))
                    try await self.say(StoryData.thursday)
                    self.offer(StoryData.thursdayReplies) {
                        self.finishGame(.real)
                    }
                }
            }
        } else if waitingForButton {
            confess()
        } else {
            showConfessAlert = true
        }
    }

    func confess() {
        isConfessing = true
        waitingForButton = false
        waitingForNext = false
        currentQuestion = nil
        endTest()
        typingPerson = nil
        larp = 0
        addRecord()
        send("其實我不會")
        run {
            try await Task.sleep(for: .seconds(3))
            try await self.say(StoryData.honestOutro)
            self.offer(StoryData.togetherReplies) {
                self.finishGame(.honest)
            }
        }
    }

    // MARK: - 小工具

    private func startTest(_ question: Question) {
        hasRetried = false
        run {
            try await self.say(question.test)
            self.testOptions = question.options.shuffled()
            self.testQuestion = question

            // 有時間限制的題目：一秒一秒倒數
            if let seconds = question.seconds, !UIAccessibility.isVoiceOverRunning {
                for second in stride(from: seconds, to: 0, by: -1) {
                    // 正在問「真的要承認？」時先不倒數
                    while self.showConfessAlert {
                        try await Task.sleep(for: .seconds(0.2))
                    }
                    self.timeLeft = second
                    try await Task.sleep(for: .seconds(1))
                }
                self.endTest()
                self.larp = min(100, self.larp + 5)
                self.finish(question, myText: nil, replies: question.tooLate, result: .late)
            }
        }
    }

    private func endTest() {
        testQuestion = nil
        testOptions = []
        timeLeft = nil
        hint = nil
    }

    private func finish(_ question: Question, myText: String?, replies: [Line], result: Outcome) {
        results[questionIndex] = result
        lastResult = result
        addRecord()
        if let myText {
            send(myText)
        }
        run {
            try await self.say(replies)
            try await Task.sleep(for: .seconds(0.6))
            let note = Note(result: result, answer: question.options[0], why: question.why, hook: question.hook)
            self.messages.append(Message(person: .me, text: "", note: note))
            self.waitingForNext = true
        }
    }

    private func ask() async throws {
        guard questionIndex < StoryData.questions.count else {
            if isReal {
                try await say(StoryData.realFinale)
            } else if skill > 0 {
                try await say(StoryData.mixedFinale)
            } else if results.values.filter({ $0 == .admitted }).count > results.count / 2 {
                try await say(StoryData.admittedFinale)
            } else {
                try await say(StoryData.caughtFinale)
            }
            waitingForButton = true
            return
        }

        let question = StoryData.questions[questionIndex]
        if questionIndex > firstIndex, StoryData.questions[questionIndex - 1].day != question.day {
            if questionIndex == StoryData.midterm.count {
                messages.append(Message(person: .me, text: "", day: "奶蛙把群組名稱改成「期末互助會」"))
            }
            messages.append(Message(person: .me, text: "", day: question.day))
            try await pause(0.8)
            try await say(yesterday(before: questionIndex))
            if questionIndex == StoryData.midterm.count {
                try await say(StoryData.finalIntro)
            }
        }
        try await say(question.opening)
        currentQuestion = question
    }

    // 新的一天，先看你昨天做了什麼：亂掰的會回來找你
    private func yesterday(before index: Int) -> [Line] {
        let lastDay = StoryData.questions[index - 1].day
        let indices = StoryData.questions.indices.filter { StoryData.questions[$0].day == lastDay }
        if let bluffed = indices.first(where: { results[$0] == .bluffed }) {
            return StoryData.questions[bluffed].later
        }
        if let helped = indices.first(where: { results[$0] == .right || results[$0] == .secondTry }) {
            return StoryData.questions[helped].thanks
        }
        return []
    }

    // 晚上的私訊
    private func play(_ night: Night) async throws {
        try await pause(0.4)
        chatPerson = night.person
        messages.append(Message(person: .me, text: "", day: night.time))
        try await say(night.lines)
        offer(night.replies) {
            try await self.pause(1.4)
            self.chatPerson = nil
            try await self.ask()
        }
    }

    private func offer(_ choices: [Reply], then next: @escaping () async throws -> Void) {
        replies = choices
        afterReply = next
    }

    // 等一下，但玩家點畫面就不等了
    private func pause(_ seconds: Double) async throws {
        var left = seconds
        while left > 0, !isHurrying {
            try await Task.sleep(for: .seconds(0.05))
            left -= 0.05
        }
        try Task.checkCancellation()
    }

    private func say(_ lines: [Line]) async throws {
        for line in lines {
            isHurrying = false
            if line.person == .me {
                try await pause(0.9)
                send(line.text)
            } else {
                try await pause(0.35)
                typingPerson = line.person
                try await pause(0.6 + Double(line.text.count) * 0.05)
                typingPerson = nil
                messages.append(Message(person: line.person, text: line.text, meme: line.meme))
                play("receive")
                AccessibilityNotification.Announcement("\(line.person.rawValue)：\(line.meme?.description ?? line.text)").post()
            }
        }
    }

    private func send(_ text: String) {
        messages.append(Message(person: .me, text: text, readers: chatPerson == nil ? 66 : 1))
        play("send")
    }

    private func finishGame(_ result: Ending) {
        ending = result
        canFinish = true
    }

    private func addRecord() {
        records.append(Record(step: records.count, larp: larp, skill: skill * 100 / total))
    }

    private func play(_ name: String) {
        if soundOn {
            sound.play(name: name)
        }
    }

    // 一次只跑一段劇情；按下「承認」時，前一段會被取消
    private func run(_ work: @escaping () async throws -> Void) {
        story?.cancel()
        story = Task {
            do {
                try await work()
            } catch {
                // 被取消時會到這裡，不用處理
            }
        }
    }
}
