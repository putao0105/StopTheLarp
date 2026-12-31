import Foundation

// 期中篇：五題基礎，還有兩段半夜的私訊
extension StoryData {
    static let midtermIntro: [Line] = [
        Line(person: .naiwa, text: "@所有人 明天期中 有人讀完了嗎"),
        Line(person: .shirui, text: "誰把我拉進這個群的"),
        Line(person: .hao, text: "我還沒讀完欸 有人會嗎"),
        Line(person: .me, text: "swiftui 喔 還好吧 蠻簡單的"),
        Line(person: .naiwa, text: "家豪來了"),
        Line(person: .hao, text: "我一直都在啊"),
        Line(person: .maoshen, text: "喔喔 那我要問你"),
        Line(person: .naiwa, text: "", meme: .know)
    ]

    static let midterm: [Question] = [
        Question(
            day: "期中前一天", topic: .stack,
            title: "字要怎麼疊在圖片上面",
            why: "VStack 是上下排，HStack 是左右排，ZStack 是前後疊。ZStack 裡寫在後面的，會蓋在前面的上面。",
            hook: "貓跳台是 VStack 排隊等飯是 HStack 貓疊貓是 ZStack",
            hint: "「疊在上面」是前後的關係，不是上下，也不是左右。",
            opening: [
                Line(person: .shirui, text: "我要把字疊在圖片上面"),
                Line(person: .shirui, text: "VStack HStack ZStack 要用哪個")
            ],
            bluff: "都差不多啦 選一個",
            bluffReplies: [
                Line(person: .shirui, text: "好 那我丟骰子"),
                Line(person: .naiwa, text: "larp")
            ],
            later: [
                Line(person: .shirui, text: "骰子說 HStack"),
                Line(person: .shirui, text: "我的字現在在圖片外面罰站")
            ],
            thanks: [
                Line(person: .shirui, text: "昨天的字疊上去了"),
                Line(person: .shirui, text: "我沒有在謝你")
            ],
            stall: "我在捷運上 等我一下",
            test: [
                Line(person: .shirui, text: "所以是哪一個")
            ],
            options: [
                "ZStack { 圖片  文字 }",
                "HStack { 圖片  文字 }",
                "VStack { 圖片  文字 }"
            ],
            rightReplies: [
                Line(person: .shirui, text: "疊上去了"),
                Line(person: .shirui, text: "但是字是黑的 圖也是黑的")
            ],
            wrongReplies: [
                Line(person: .shirui, text: "它們只是站在一起"),
                Line(person: .shirui, text: "沒有疊")
            ],
            honest: "我都三個輪流試",
            honestReplies: [
                Line(person: .hao, text: "原來可以輪流試"),
                Line(person: .shirui, text: "這算方法嗎")
            ]
        ),
        Question(
            day: "期中前一天", topic: .modifier,
            title: "padding 和 background 誰先寫",
            why: "修飾器會照順序做。先 padding 把範圍撐大，再 background，顏色才會塗到整塊。反過來寫，就只塗到字後面那一點點。",
            hook: "先給貓換大紙箱 再塗顏色 不然只會塗到貓",
            hint: "先撐大，再上色。",
            opening: [
                Line(person: .naiwa, text: "我按鈕的黃色只有一點點"),
                Line(person: .naiwa, text: "我有加 padding 啊")
            ],
            bluff: "你螢幕太小吧",
            bluffReplies: [
                Line(person: .naiwa, text: "我用 iPad 欸"),
                Line(person: .shirui, text: "larp")
            ],
            later: [
                Line(person: .naiwa, text: "我昨天接到客廳的電視看"),
                Line(person: .naiwa, text: "黃色還是一點點"),
                Line(person: .naiwa, text: "我爸問我在看什麼")
            ],
            thanks: [
                Line(person: .naiwa, text: "我的按鈕現在大到可以停車"),
                Line(person: .shirui, text: "padding 不是越多越好")
            ],
            stall: "我洗完澡回你",
            test: [
                Line(person: .naiwa, text: "所以到底誰先")
            ],
            options: [
                ".padding().background(.yellow)",
                ".background(.yellow).padding()",
                ".background(.padding)"
            ],
            rightReplies: [
                Line(person: .naiwa, text: "變大了"),
                Line(person: .naiwa, text: "原來順序有差喔")
            ],
            wrongReplies: [
                Line(person: .naiwa, text: "還是小小一塊")
            ],
            honest: "我都換來換去 換到好看為止",
            honestReplies: [
                Line(person: .hao, text: "我也是"),
                Line(person: .naiwa, text: "我換到不好看了")
            ]
        ),
        Question(
            day: "期中前一天", topic: .interpolation,
            title: "怎麼把變數放進文字裡",
            why: "引號裡的字會照著印出來。要放變數的值，就用 \\( ) 把它包起來，Swift 看到才會去拿裡面的東西。",
            hook: "\\( ) 是紙箱 變數要坐進去 大家才看得到牠",
            hint: "變數要用 \\( ) 包起來，斜線在括號前面。",
            opening: [
                Line(person: .hao, text: "我的畫面一直顯示 我叫 name"),
                Line(person: .hao, text: "可是我不叫 name")
            ],
            bluff: "那你改名叫 name 啊",
            bluffReplies: [
                Line(person: .hao, text: "喔 好"),
                Line(person: .shirui, text: "他真的會去改")
            ],
            later: [
                Line(person: .hao, text: "我查了 改名要帶身分證"),
                Line(person: .shirui, text: "你看看你")
            ],
            thanks: [
                Line(person: .hao, text: "我現在每一頁都有寫 我叫家豪"),
                Line(person: .naiwa, text: "我們知道")
            ],
            stall: "我倒個垃圾 等我",
            test: [
                Line(person: .hao, text: "那我要怎麼寫")
            ],
            options: [
                "Text(\"我叫 \\(name)\")",
                "Text(\"我叫 name\")",
                "Text(\"我叫 $name\")"
            ],
            rightReplies: [
                Line(person: .hao, text: "出來了"),
                Line(person: .hao, text: "我叫家豪")
            ],
            wrongReplies: [
                Line(person: .hao, text: "它還是不認識我")
            ],
            honest: "我也看不出來哪裡錯",
            honestReplies: [
                Line(person: .hao, text: "它長得很像對的"),
                Line(person: .naiwa, text: "這句好有道理")
            ]
        ),
        Question(
            day: "期中當天", topic: .condition,
            title: "if 後面要怎麼問",
            why: "== 是在問「一不一樣」，= 是把值放進去。if 後面要放一個問題，答案是 true 才會做大括號裡的事。",
            hook: "== 是問貓餓不餓 = 是直接把貓餵飽",
            hint: "這裡是在「問」是不是 0，不是把它變成 0。",
            opening: [
                Line(person: .maoshen, text: "罐頭剩 0 個的時候 我要它警告我"),
                Line(person: .maoshen, text: "它要怎麼知道剩 0 個")
            ],
            bluff: "你自己看一下櫃子就好",
            bluffReplies: [
                Line(person: .maoshen, text: "有道理"),
                Line(person: .shirui, text: "沒道理")
            ],
            later: [
                Line(person: .maoshen, text: "期中那題 我寫 自己看櫃子"),
                Line(person: .maoshen, text: "老師給我一分 說是同情分")
            ],
            thanks: [
                Line(person: .maoshen, text: "期中有考 =="),
                Line(person: .maoshen, text: "我寫對了 貓也很驚訝")
            ],
            stall: "我找一下學生證",
            test: [
                Line(person: .maoshen, text: "所以 if 那行怎麼寫")
            ],
            options: [
                "if cans == 0 { Text(\"快去買\") }",
                "if cans = 0 { Text(\"快去買\") }",
                "if cans == 0 then Text(\"快去買\")"
            ],
            rightReplies: [
                Line(person: .maoshen, text: "斷糧警報 正式上線"),
                Line(person: .shirui, text: "你就是忘記買")
            ],
            wrongReplies: [
                Line(person: .maoshen, text: "紅字"),
                Line(person: .maoshen, text: "貓在看我")
            ],
            honest: "我常常少打一個 =",
            honestReplies: [
                Line(person: .hao, text: "我常常多打一個"),
                Line(person: .maoshen, text: "你們加起來剛好")
            ]
        ),
        Question(
            day: "期中當天", topic: .image,
            title: "圖片太大怎麼縮小",
            why: "圖片預設是原本的大小，只加 frame 也縮不了它。先寫 resizable()，意思是「可以縮放」，再用 scaledToFit() 照比例塞進畫面。",
            hook: "沒加 resizable 的貓 塞不進紙箱",
            hint: "要先說它可以縮放，後面才縮得了。",
            opening: [
                Line(person: .naiwa, text: "我放了貓神的照片"),
                Line(person: .naiwa, text: "整個螢幕只看得到鼻子")
            ],
            bluff: "你手機拿遠一點",
            bluffReplies: [
                Line(person: .naiwa, text: "我手不夠長"),
                Line(person: .hao, text: "我可以幫你拿")
            ],
            later: [
                Line(person: .naiwa, text: "期中的時候 家豪真的站在走廊幫我拿手機"),
                Line(person: .hao, text: "還是只有鼻子")
            ],
            thanks: [
                Line(person: .naiwa, text: "期中有考圖片那個"),
                Line(person: .naiwa, text: "我的貓整隻都有出來")
            ],
            stall: "我快到教室了 等我",
            test: [
                Line(person: .naiwa, text: "Image(\"cat\") 後面要接什麼"),
                Line(person: .naiwa, text: "要進教室了 快")
            ],
            options: [
                ".resizable().scaledToFit()",
                ".frame(width: 100)",
                ".scaledToFit().resizable()"
            ],
            rightReplies: [
                Line(person: .naiwa, text: "整隻都在了"),
                Line(person: .maoshen, text: "真帥")
            ],
            wrongReplies: [
                Line(person: .naiwa, text: "現在是鼻孔"),
                Line(person: .naiwa, text: "等等 助教遲到了 還有時間")
            ],
            seconds: 25,
            tooLate: [
                Line(person: .naiwa, text: "來不及了 我進去了")
            ],
            honest: "我都直接找小張的圖",
            honestReplies: [
                Line(person: .naiwa, text: "天才"),
                Line(person: .shirui, text: "那叫逃避")
            ]
        )
    ]

    static let midtermNights: [String: Night] = [
        "期中前一天": Night(
            person: .naiwa,
            time: "期中前一天 23:20・奶蛙私訊你",
            lines: [
                Line(person: .naiwa, text: "欸 我問你一個不好笑的"),
                Line(person: .naiwa, text: "你有沒有大家都在笑"),
                Line(person: .naiwa, text: "但是你不知道在笑什麼過"),
                Line(person: .naiwa, text: "我都先笑")
            ],
            replies: [
                Reply(text: "有啊 我也都先笑", larp: -5, lines: [
                    Line(person: .naiwa, text: "哈哈哈"),
                    Line(person: .naiwa, text: "剛剛這個是真的笑")
                ]),
                Reply(text: "沒有欸 你是不是該睡了", larp: 5, lines: [
                    Line(person: .naiwa, text: "哈哈哈對"),
                    Line(person: .naiwa, text: "晚安")
                ])
            ]
        ),
        "期中當天": Night(
            person: .maoshen,
            time: "期中隔天 04:06・貓神私訊你",
            lines: [
                Line(person: .maoshen, text: "ㄎㄎㄎㄎㄎㄎㄎㄎ"),
                Line(person: .maoshen, text: "抱歉 貓踩的"),
                Line(person: .maoshen, text: "既然你醒了 期中寫得怎樣")
            ],
            replies: [
                Reply(text: "還行吧 蠻簡單的", larp: 5, lines: [
                    Line(person: .maoshen, text: "太強了"),
                    Line(person: .maoshen, text: "那期末我也問你")
                ]),
                Reply(text: "有一題是用猜的", larp: -5, lines: [
                    Line(person: .maoshen, text: "我每題都用猜的"),
                    Line(person: .maoshen, text: "選擇題是貓選的"),
                    Line(person: .maoshen, text: "牠分數比我高")
                ])
            ]
        )
    ]

    // 從期中一路玩過來，期末開場時大家已經把你當高手
    static let finalIntro: [Line] = [
        Line(person: .naiwa, text: "@所有人 期末 app 有人開始了嗎"),
        Line(person: .hao, text: "我不會寫欸"),
        Line(person: .naiwa, text: "問那個說蠻簡單的"),
        Line(person: .me, text: "…還好啦"),
        Line(person: .shirui, text: "他猶豫了")
    ]
}
