import Foundation

// 期末篇和結局的台詞在這裡，期中篇在 MidtermData.swift
enum StoryData {
    static let questions = midterm + finals

    // 直接從期末開始玩的開場
    static let intro: [Line] = [
        Line(person: .naiwa, text: "@所有人 期末 app 有人開始了嗎"),
        Line(person: .shirui, text: "誰把我拉進這個群的"),
        Line(person: .hao, text: "我不會寫欸 有人會嗎"),
        Line(person: .me, text: "swiftui 喔 還好吧 蠻簡單的"),
        Line(person: .naiwa, text: "家豪來了"),
        Line(person: .hao, text: "我一直都在啊"),
        Line(person: .maoshen, text: "喔喔 那我要問你"),
        Line(person: .naiwa, text: "", meme: .know)
    ]

    static let finals: [Question] = [
        Question(
            day: "星期一", topic: .state,
            title: "怎麼讓數字會變",
            why: "畫面上會變的資料要加 @State。它一變，SwiftUI 就會自動把畫面更新。let 是不能改的，所以不行。",
            hook: "沒加 @State 的變數是睡著的貓 你叫牠 牠不會動",
            hint: "要會變，所以不能用 let。@State 要寫在 var 的前面。",
            opening: [
                Line(person: .shirui, text: "欸 我的數字按了都不會變"),
                Line(person: .shirui, text: "有人說要加 @State 那是啥")
            ],
            bluff: "就一種 state 的感覺",
            bluffReplies: [
                Line(person: .naiwa, text: "哈哈哈哈哈哈"),
                Line(person: .naiwa, text: "larp")
            ],
            later: [
                Line(person: .shirui, text: "助教問我 @State 是什麼"),
                Line(person: .shirui, text: "我說 是一種 state 的感覺"),
                Line(person: .shirui, text: "他請我坐下")
            ],
            thanks: [
                Line(person: .shirui, text: "昨天你講的那個有用"),
                Line(person: .shirui, text: "我沒有在謝你")
            ],
            stall: "等我一下 我在吃飯",
            test: [
                Line(person: .shirui, text: "所以我要寫哪個")
            ],
            options: [
                "@State private var count = 0",
                "let count = 0",
                "var count = @State 0"
            ],
            rightReplies: [
                Line(person: .shirui, text: "會動了"),
                Line(person: .shirui, text: "這件事不要說出去")
            ],
            wrongReplies: [
                Line(person: .shirui, text: "紅字"),
                Line(person: .shirui, text: "我才問一題欸")
            ],
            honest: "這題我不太確定欸",
            honestReplies: [
                Line(person: .hao, text: "我也是"),
                Line(person: .naiwa, text: "哈哈哈好誠實")
            ]
        ),
        Question(
            day: "星期一", topic: .binding,
            title: "開關前面為什麼有 $",
            why: "Toggle 需要能「改」你的變數。$isFeeding 是把變數借給它改，只寫 isFeeding 是只給它看。錯誤訊息裡的 Binding 就是「要用借的」。",
            hook: "$ 是把碗借出去 沒有 $ 別人只能看碗 不能裝飯",
            hint: "Toggle 要能改它，所以變數前面要有 $，而且不要加引號。",
            opening: [
                Line(person: .maoshen, text: "我在做餵貓的開關"),
                Line(person: .maoshen, text: "Toggle 裡那個 $ 是幹嘛的 香油錢嗎")
            ],
            bluff: "那個先不用管",
            bluffReplies: [
                Line(person: .maoshen, text: "可是拿掉就紅字欸"),
                Line(person: .naiwa, text: "larp")
            ],
            later: [
                Line(person: .maoshen, text: "你說 $ 不用管 我就刪了"),
                Line(person: .maoshen, text: "現在那個開關是裝飾品")
            ],
            thanks: [
                Line(person: .maoshen, text: "開關我昨天按了一整晚"),
                Line(person: .shirui, text: "貓還好嗎")
            ],
            stall: "我手機快沒電 等等回你",
            test: [
                Line(person: .maoshen, text: "所以開關那行怎麼寫")
            ],
            options: [
                "Toggle(\"開飯\", isOn: $isFeeding)",
                "Toggle(\"開飯\", isOn: isFeeding)",
                "Toggle(\"開飯\", isOn: \"$isFeeding\")"
            ],
            rightReplies: [
                Line(person: .maoshen, text: "投餵系統 正式啟動"),
                Line(person: .shirui, text: "你就是餵貓"),
                Line(person: .maoshen, text: "ㄎㄎㄎㄎㄎㄎ"),
                Line(person: .maoshen, text: "剛剛是貓")
            ],
            wrongReplies: [
                Line(person: .maoshen, text: "它說不能轉成 Binding<Bool>"),
                Line(person: .maoshen, text: "ㄎㄎ")
            ],
            honest: "我都照抄 沒想過為什麼",
            honestReplies: [
                Line(person: .maoshen, text: "我都拿去拜"),
                Line(person: .hao, text: "原來可以拜")
            ]
        ),
        Question(
            day: "星期一", topic: .sheet,
            title: "怎麼讓新畫面從下面滑上來",
            why: "sheet 會看 show 是不是 true。它關掉時要把 show 改回 false，所以一樣要加 $。想用按鈕關掉它，就在那一頁裡寫 dismiss()。",
            hook: "show 變 true 就開 關掉要改回 false 所以要 $",
            hint: "跟剛剛的 Toggle 一樣，要讓它能改 show。",
            opening: [
                Line(person: .naiwa, text: "那種從下面滑上來的畫面"),
                Line(person: .naiwa, text: "叫什麼")
            ],
            bluff: "滑動視窗啊",
            bluffReplies: [
                Line(person: .naiwa, text: "google 出來都是演算法"),
                Line(person: .shirui, text: "那是 leetcode 吧")
            ],
            later: [
                Line(person: .naiwa, text: "我昨天學了一整晚滑動視窗"),
                Line(person: .naiwa, text: "跟那個畫面一點關係都沒有")
            ],
            thanks: [
                Line(person: .naiwa, text: "我把每一頁都改成滑出來的"),
                Line(person: .shirui, text: "拜託不要")
            ],
            stall: "我媽叫我 等一下",
            test: [
                Line(person: .naiwa, text: "所以是哪一行")
            ],
            options: [
                ".sheet(isPresented: $show) { }",
                ".sheet(isPresented: show) { }",
                "if show { sheet() }"
            ],
            rightReplies: [
                Line(person: .naiwa, text: "滑出來了哈哈哈")
            ],
            wrongReplies: [
                Line(person: .naiwa, text: "只有紅字滑出來")
            ],
            honest: "我知道你說哪個 但我忘記名字",
            honestReplies: [
                Line(person: .naiwa, text: "對就是那個"),
                Line(person: .hao, text: "哪個")
            ]
        ),
        Question(
            day: "星期二", topic: .animation,
            title: "動畫為什麼不動",
            why: "value 是在說「盯著誰」。moved 一變，動畫才會跑。放 100 的話，100 永遠不會變，所以永遠不動。",
            hook: "value 是逗貓棒 你晃它貓才動 你放一塊磚頭 貓不會理你",
            hint: "看 .offset 那行，誰決定要不要移動？是 moved，把它放在 value: 後面。",
            opening: [
                Line(person: .naiwa, text: "我的動畫不動"),
                Line(person: .naiwa, text: "弄二十分鐘了"),
                Line(person: .naiwa, text: ".offset(x: moved ? 100 : 0)")
            ],
            bluff: "你電腦太舊了吧",
            bluffReplies: [
                Line(person: .naiwa, text: "上個月買的欸"),
                Line(person: .shirui, text: "怪電腦 經典")
            ],
            later: [
                Line(person: .naiwa, text: "我跟我姊借了新電腦"),
                Line(person: .naiwa, text: "還是不會動"),
                Line(person: .naiwa, text: "她在旁邊看")
            ],
            thanks: [
                Line(person: .naiwa, text: "欸 我昨天的動畫還在動"),
                Line(person: .hao, text: "你沒有關掉嗎")
            ],
            stall: "在上廁所 等我",
            test: [
                Line(person: .naiwa, text: "所以 animation 那行要怎麼寫")
            ],
            options: [
                ".animation(.bouncy, value: moved)",
                ".animation(.bouncy, value: 100)",
                ".animation(moved)"
            ],
            rightReplies: [
                Line(person: .naiwa, text: "動了動了"),
                Line(person: .naiwa, text: "你廁所上好久")
            ],
            wrongReplies: [
                Line(person: .naiwa, text: "還是不動"),
                Line(person: .naiwa, text: "它在已讀我")
            ],
            honest: "我的也不會動",
            honestReplies: [
                Line(person: .shirui, text: "那你昨天在大聲什麼"),
                Line(person: .hao, text: "我的有動 但我不知道為什麼")
            ]
        ),
        Question(
            day: "星期二", topic: .state,
            title: "self is immutable 是什麼意思",
            why: "畫面是 struct，裡面的變數平常不能改。加上 @State 就可以改了，它真的不是在罵你。",
            hook: "看到 immutable 先去看 var 前面有沒有 @State",
            hint: "跟星期一第一題是同一件事：想改它，要先加什麼？",
            opening: [
                Line(person: .maoshen, text: "我在算貓吃了幾罐"),
                Line(person: .maoshen, text: "count += 1 它說 self is immutable"),
                Line(person: .maoshen, text: "它是在罵我嗎")
            ],
            bluff: "重開 Xcode 就好",
            bluffReplies: [
                Line(person: .maoshen, text: "開七次了 還是一樣"),
                Line(person: .naiwa, text: "七次哈哈哈")
            ],
            later: [
                Line(person: .maoshen, text: "我重開到第 30 次了"),
                Line(person: .maoshen, text: "貓現在聽到開機聲就走")
            ],
            thanks: [
                Line(person: .maoshen, text: "昨天算出來了 貓吃了 9 罐"),
                Line(person: .hao, text: "一天嗎")
            ],
            stall: "我看一下喔",
            knownText: "沒有在罵你啦",
            test: [
                Line(person: .maoshen, text: "那我要改哪裡")
            ],
            options: [
                "count 前面加 @State",
                "count 改成用 let",
                "count += 1 改成 count = 1"
            ],
            rightReplies: [
                Line(person: .maoshen, text: "有了 變 1 了"),
                Line(person: .maoshen, text: "貓的戰鬥力也 +1"),
                Line(person: .shirui, text: "牠只是變胖")
            ],
            wrongReplies: [
                Line(person: .maoshen, text: "又被罵了"),
                Line(person: .maoshen, text: "ㄎㄎㄎ;;;;")
            ],
            honest: "這個錯我看過 但忘記怎麼修",
            honestReplies: [
                Line(person: .maoshen, text: "我也是 每次都忘"),
                Line(person: .hao, text: "我每天都看到")
            ]
        ),
        Question(
            day: "星期二", topic: .list,
            title: "很多資料要怎麼一次顯示",
            why: "ForEach 會把每一罐各做成一個 Text。畫面裡不能直接寫 for 迴圈。",
            hook: "罐頭再多 ForEach 寫一次就好",
            hint: "畫面裡不能直接寫 for。要用名字很像的那個。",
            opening: [
                Line(person: .maoshen, text: "昨天貓踩我鍵盤 多了 400 行"),
                Line(person: .maoshen, text: "我一個字都不敢刪"),
                Line(person: .shirui, text: "然後呢"),
                Line(person: .maoshen, text: "build succeeded"),
                Line(person: .naiwa, text: "", meme: .iq),
                Line(person: .maoshen, text: "對了 我買了 67 個罐頭要顯示"),
                Line(person: .maoshen, text: "要寫 67 個 Text 嗎")
            ],
            bluff: "對啊 慢慢打",
            bluffReplies: [
                Line(person: .maoshen, text: "我寫到第 12 罐了"),
                Line(person: .naiwa, text: "larp"),
                Line(person: .shirui, text: "誰去叫他停")
            ],
            later: [
                Line(person: .maoshen, text: "67 個都打完了"),
                Line(person: .maoshen, text: "然後有人跟我說 ForEach")
            ],
            thanks: [
                Line(person: .maoshen, text: "67 罐 今天剩 66"),
                Line(person: .shirui, text: "你偷吃喔")
            ],
            stall: "你先不要寫 等我",
            test: [
                Line(person: .maoshen, text: "我停了 然後呢")
            ],
            options: [
                "ForEach(cans, id: \\.self) { can in Text(can) }",
                "for can in cans { Text(can) }",
                "Text(cans)"
            ],
            rightReplies: [
                Line(person: .maoshen, text: "67 罐 全員到齊"),
                Line(person: .maoshen, text: "貓聞了一下 去喝浴室的水")
            ],
            wrongReplies: [
                Line(person: .maoshen, text: "不行 紅字"),
                Line(person: .maoshen, text: "那我先一個一個寫")
            ],
            honest: "應該有比較快的 可是我不知道",
            honestReplies: [
                Line(person: .maoshen, text: "那我先不寫了"),
                Line(person: .hao, text: "我也寫了 20 個")
            ]
        ),
        Question(
            day: "星期三", topic: .optional,
            title: "App 為什麼一打開就閃退",
            why: "food 可能是空的，也就是 nil。用 ! 硬拿，遇到空的就會閃退。if let 會先看有沒有東西，有才拿出來。",
            hook: "先看碗裡有沒有飯 再吃 對空碗硬吃 整個 app 會昏倒",
            hint: "先檢查有沒有東西，「如果有，就讓我用」。",
            opening: [
                Line(person: .hao, text: "我的 app 一打開就閃退"),
                Line(person: .hao, text: "它說 unexpectedly found nil")
            ],
            bluff: "nil 就是…nil 啊",
            bluffReplies: [
                Line(person: .hao, text: "喔 好"),
                Line(person: .shirui, text: "你連家豪都騙")
            ],
            stall: "家豪你等我五分鐘",
            test: [
                Line(person: .hao, text: "我寫 Text(food!)"),
                Line(person: .hao, text: "要改成什麼")
            ],
            options: [
                "if let food { Text(food) }",
                "Text(food!!)",
                "Text(food = nil)"
            ],
            rightReplies: [
                Line(person: .hao, text: "沒閃退了 謝謝")
            ],
            wrongReplies: [
                Line(person: .hao, text: "還是不行"),
                Line(person: .hao, text: "沒關係 謝謝你")
            ],
            honest: "我不會 但我可以陪你看",
            honestReplies: [
                Line(person: .hao, text: "好"),
                Line(person: .naiwa, text: "我怎麼笑不出來")
            ]
        ),
        Question(
            day: "星期三", topic: .sheet,
            title: "怎麼把 sheet 關掉",
            why: "dismiss 是 SwiftUI 給的指令，意思是「關掉現在這一頁」。前面要先寫 @Environment(\\.dismiss) var dismiss。",
            hook: "dismiss() 就是對這一頁說 下去",
            hint: "dismiss 是「退下」，會關掉這一頁。return 只是結束這段程式，不會關頁面。",
            opening: [
                Line(person: .naiwa, text: "我 sheet 的叉叉按了沒反應"),
                Line(person: .naiwa, text: "我現在困在裡面"),
                Line(person: .shirui, text: "第 41 頁有寫"),
                Line(person: .naiwa, text: "什麼第 41 頁"),
                Line(person: .shirui, text: "沒有"),
                Line(person: .shirui, text: "不要 tag 我")
            ],
            bluff: "你按大力一點",
            bluffReplies: [
                Line(person: .naiwa, text: "按了 沒用"),
                Line(person: .shirui, text: "廢話")
            ],
            stall: "叉叉喔 等我一下",
            knownText: "你叉叉裡面有寫東西嗎",
            test: [
                Line(person: .naiwa, text: "我叉叉那邊是空的 要寫什麼")
            ],
            options: [
                "dismiss()",
                "return",
                "sheet = nil"
            ],
            rightReplies: [
                Line(person: .naiwa, text: "我出來了"),
                Line(person: .naiwa, text: "外面現在是民國幾年")
            ],
            wrongReplies: [
                Line(person: .naiwa, text: "還是關不掉")
            ],
            honest: "我都直接往下滑",
            honestReplies: [
                Line(person: .naiwa, text: "也是可以"),
                Line(person: .hao, text: "我都重開")
            ]
        ),
        Question(
            day: "星期三", topic: .binding,
            title: "Slider 為什麼要 Binding",
            why: "跟「開飯」的開關一樣，Slider 要能改 volume，所以要用 $volume 借給它。",
            hook: "又是那個碗 要讓它裝 就用 $ 借它",
            hint: "它說要 Binding，跟「開飯」的開關是同一題。",
            opening: [
                Line(person: .shirui, text: "我下一個 demo"),
                Line(person: .shirui, text: "Slider 那行紅的 說要 Binding<Double>"),
                Line(person: .shirui, text: "可以 tag 我"),
                Line(person: .naiwa, text: "", meme: .who)
            ],
            bluff: "你先 demo 別的",
            bluffReplies: [
                Line(person: .shirui, text: "我只有這個"),
                Line(person: .naiwa, text: "那你 demo 你的臉")
            ],
            stall: "撐住 我馬上回你",
            knownText: "貼上來 快",
            test: [
                Line(person: .shirui, text: "Slider(value: 這裡要填什麼)"),
                Line(person: .shirui, text: "老師在叫我了")
            ],
            options: [
                "$volume",
                "volume",
                "&volume"
            ],
            rightReplies: [
                Line(person: .shirui, text: "過了"),
                Line(person: .shirui, text: "剛剛那句可以 tag 我 收回")
            ],
            wrongReplies: [
                Line(person: .shirui, text: "還是紅的"),
                Line(person: .shirui, text: "老師說再給我一分鐘"),
                Line(person: .naiwa, text: "", meme: .son)
            ],
            seconds: 20,
            tooLate: [
                Line(person: .shirui, text: "來不及了 我上台了"),
                Line(person: .naiwa, text: "", meme: .son)
            ],
            honest: "我現在也看不出來",
            honestReplies: [
                Line(person: .shirui, text: "好 我上去演"),
                Line(person: .hao, text: "加油")
            ]
        )
    ]

    // 晚上的私訊，用當天的星期幾來找
    static let finalNights: [String: Night] = [
        "星期一": Night(
            person: .hao,
            time: "星期一 23:48・家豪私訊你",
            lines: [
                Line(person: .hao, text: "你睡了嗎"),
                Line(person: .hao, text: "今天又有人叫我表演打碟"),
                Line(person: .hao, text: "我穿黑的只是因為冷"),
                Line(person: .hao, text: "對了 你今天講的我都抄下來了"),
                Line(person: .hao, text: "可是我看不懂我抄的")
            ],
            replies: [
                Reply(text: "筆記多看幾次就會了啦", larp: 5, lines: [
                    Line(person: .hao, text: "你也是這樣學的喔"),
                    Line(person: .hao, text: "好 那我再看一次")
                ]),
                Reply(text: "其實我也看不太懂", larp: -5, lines: [
                    Line(person: .hao, text: "真的喔"),
                    Line(person: .hao, text: "那我比較敢睡了")
                ])
            ]
        ),
        "星期二": Night(
            person: .shirui,
            time: "星期二 02:13・屎瑞克私訊你",
            lines: [
                Line(person: .shirui, text: "你今天那些去哪裡看的"),
                Line(person: .shirui, text: "是不是有一份筆記"),
                Line(person: .shirui, text: "我朋友想知道")
            ],
            replies: [
                Reply(text: "沒有啊 我自己會的", larp: 5, lines: [
                    Line(person: .shirui, text: "喔"),
                    Line(person: .shirui, text: "那第 23 頁有錯字也不關你的事")
                ]),
                Reply(text: "有 寫得蠻好懂的", larp: -5, lines: [
                    Line(person: .shirui, text: "喔"),
                    Line(person: .shirui, text: "他說謝謝"),
                    Line(person: .shirui, text: "我朋友")
                ])
            ]
        )
    ]

    // 真的學會了：最後問一句，然後等玩家去按右上角的按鈕
    static let realFinale: [Line] = [
        Line(person: .shirui, text: "我 demo 完了"),
        Line(person: .shirui, text: "老師問的我大部分都會"),
        Line(person: .shirui, text: "你到底什麼時候學的")
    ]

    // 按鈕沒反應之後
    static let realOutro: [Line] = [
        Line(person: .me, text: "就這幾天"),
        Line(person: .me, text: "我一直在看一份匿名筆記"),
        Line(person: .shirui, text: "…"),
        Line(person: .shirui, text: "那份 67 頁的？"),
        Line(person: .shirui, text: "我寫的"),
        Line(person: .naiwa, text: "哈哈哈哈哈哈哈"),
        Line(person: .naiwa, text: "等等 你會？"),
        Line(person: .shirui, text: "我有很多層"),
        Line(person: .naiwa, text: "ZStack 喔"),
        Line(person: .shirui, text: "不要 tag 我"),
        Line(person: .hao, text: "所以你一開始是裝的喔"),
        Line(person: .me, text: "對"),
        Line(person: .hao, text: "那你才是家豪"),
        Line(person: .hao, text: "我以為只有我不會")
    ]

    // 真的學會之後，換你決定怎麼跟下一個人說
    static let thursday: [Line] = [
        Line(person: .hao, text: "我妹下學期也要修這門"),
        Line(person: .hao, text: "她問 swiftui 難嗎")
    ]

    static let thursdayReplies: [Reply] = [
        Reply(text: "還好吧 蠻簡單的", larp: 10, lines: [
            Line(person: .naiwa, text: "又來"),
            Line(person: .shirui, text: "不要教壞小孩"),
            Line(person: .me, text: "好啦 很難"),
            Line(person: .me, text: "我第一題就不會"),
            Line(person: .hao, text: "那她可以問你嗎"),
            Line(person: .me, text: "可以 tag 我")
        ]),
        Reply(text: "很難 但是可以問我", lines: [
            Line(person: .hao, text: "好 我跟她說"),
            Line(person: .shirui, text: "也可以 tag 我"),
            Line(person: .naiwa, text: "你誰"),
            Line(person: .shirui, text: "只有今天"),
            Line(person: .maoshen, text: "ㄎㄎㄎㄎ"),
            Line(person: .hao, text: "貓也可以問嗎")
        ])
    ]

    // 有答對幾題，但還是亂講太多
    static let mixedFinale: [Line] = [
        Line(person: .shirui, text: "我 demo 完了"),
        Line(person: .shirui, text: "你教的有些是對的"),
        Line(person: .shirui, text: "有些老師聽完去喝水"),
        Line(person: .naiwa, text: "larp"),
        Line(person: .maoshen, text: "那我那題是對的嗎")
    ]

    // 每題都老實說不會：沒有人會罵你
    static let admittedFinale: [Line] = [
        Line(person: .shirui, text: "我 demo 完了"),
        Line(person: .shirui, text: "你一直說不會"),
        Line(person: .hao, text: "我們是不是同一個人"),
        Line(person: .naiwa, text: "哈哈哈 等等"),
        Line(person: .naiwa, text: "原來可以說不會喔")
    ]

    // 兩次都答錯時，輪流講一句
    static let wrongTwice: [Line] = [
        Line(person: .hao, text: "沒事 我也是"),
        Line(person: .hao, text: "這題我也錯"),
        Line(person: .hao, text: "好難")
    ]

    // 一題都沒答對：被洗版
    static let caughtFinale: [Line] = [
        Line(person: .shirui, text: "我 demo 完了"),
        Line(person: .shirui, text: "老師說 你教的沒有一個對"),
        Line(person: .naiwa, text: "larp 哈哈哈哈哈哈"),
        Line(person: .maoshen, text: "ㄌㄚㄖㄆ"),
        Line(person: .shirui, text: "貓都知道")
    ]

    // 按下按鈕承認之後，大家的秘密
    static let honestOutro: [Line] = [
        Line(person: .hao, text: "我也不會啊"),
        Line(person: .hao, text: "我從一開始就在講"),
        Line(person: .naiwa, text: "…"),
        Line(person: .naiwa, text: "其實我從國中就聽不懂"),
        Line(person: .naiwa, text: "護理師問我哪裡痛 我也聽不懂"),
        Line(person: .hao, text: "那你現在聽得懂嗎"),
        Line(person: .naiwa, text: "哈哈哈哈哈哈"),
        Line(person: .maoshen, text: "我一行都沒寫"),
        Line(person: .maoshen, text: "我的 app 是貓踩出來的"),
        Line(person: .maoshen, text: "ㄎㄎㄎㄎㄎㄎㄎ"),
        Line(person: .shirui, text: "匿名筆記是我寫的"),
        Line(person: .shirui, text: "我也不會 所以抄了 67 頁"),
        Line(person: .hao, text: "那明天要不要一起改")
    ]

    static let togetherReplies: [Reply] = [
        Reply(text: "好 我帶筆電", lines: [
            Line(person: .naiwa, text: "我帶零食"),
            Line(person: .shirui, text: "我帶 67 頁"),
            Line(person: .maoshen, text: "我帶貓"),
            Line(person: .hao, text: "我人到")
        ]),
        Reply(text: "可是我真的什麼都不會", lines: [
            Line(person: .hao, text: "我也是啊"),
            Line(person: .hao, text: "所以才要一起"),
            Line(person: .shirui, text: "下午兩點 不要遲到")
        ])
    ]
}
