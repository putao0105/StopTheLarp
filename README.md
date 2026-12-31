# Stop the Larp

![Stop the Larp](medium/00-cover.png)

[看 demo 影片（1 分 43 秒，有音樂）](https://cdn.jsdelivr.net/gh/putao0105/StopTheLarp@5af1c79307/medium/demo.mp4)

一個 SwiftUI 聊天室小遊戲。larp 是網路用語，意思是「在演」：明明不會，卻裝得很會。

你在班群說了一句「蠻簡單的」，從期中到期末，大家都來問你。
可以繼續裝、偷查（查完要自己答對才算），或按下右上角的 **Stop the larp** 承認自己不會。

- 兩個結局
- 期中 5 題、期末 9 題，其中兩題有倒數
- 會記得你說過什麼：亂掰的答案，隔天會回來找你
- 四段半夜的私訊
- 十一張可以動手試的小抄：`VStack / HStack / ZStack`、修飾器順序、字串插值、`if`、`Image`、`@State`、`Binding`、`sheet`、`animation`、`ForEach`、`optional`
- 結局用 Swift Charts 畫出你在裝和真的會的變化
- 結局後可以私訊家豪（Apple Foundation Models，需要支援 Apple Intelligence 的裝置）

![玩法](medium/01-play.png)
![劇情](medium/02-story.png)
![結局](medium/03-ending.png)

台詞都在 `StopTheLarp/Data/`。用 Xcode 打開 `StopTheLarp.xcodeproj` 就能執行。

## 群組裡的人

家豪、奶蛙、屎瑞克、貓神。暱稱致敬網路迷因，都是虛構的同學。頭像全部用 SwiftUI 的 `Circle`、`RoundedRectangle`、`Path` 畫出來，會眨眼。梗圖是網路上的迷因圖，版權屬於原作者，這裡只用在課堂作業。

Demo 影片的音樂：[Corporate Innovative](https://freemusicarchive.org/music/Scott_Holmes/corporate-background-music/Corporate_Innovative_1438/)，Scott Holmes Music，來自 Free Music Archive，授權 [CC BY-NC 4.0](https://creativecommons.org/licenses/by-nc/4.0/)，配合影片長度剪輯過。

這個 App 是跟 AI（Claude）一起做的。
