import SwiftUI

// 大頭貼全部用 SwiftUI 的形狀畫出來，沒有用圖片。
// 每個人都畫在 100 x 100 的格子裡，(0, 0) 是正中間，最後再縮放成需要的大小。
struct Avatar: View {
    let person: Person
    var size: CGFloat = 36
    var blinks = false

    var body: some View {
        ZStack {
            switch person {
            case .me: Color.gray
            case .hao: HaoFace(blinks: blinks)
            case .naiwa: FrogFace()
            case .shirui: OrcFace(blinks: blinks)
            case .maoshen: CatFace(blinks: blinks)
            }
        }
        .frame(width: 100, height: 100)
        .drawingGroup()   // 先合成一張圖，聊天室訊息很多時才不會卡
        .clipShape(.circle)
        .scaleEffect(size / 100)
        .frame(width: size, height: size)
        .accessibilityHidden(true)
    }
}

// 家豪：半夜在宿舍看手機，沒有表情
struct HaoFace: View {
    let blinks: Bool

    var body: some View {
        ZStack {
            Color.night
            // 半夜的宿舍，光是手機照的
            Ellipse().spot(.nightGlow, w: 110, h: 74, x: 0, y: 46)
            Blob(-30, 24, 30, 24, 50, 38, 58, 70, -58, 70, -50, 38).paint(.hood)
            Blob(-8, -46, 16, -44, 36, -26, 41, 4, 32, 34, 0, 42, -32, 34, -41, 4, -34, -28).paint(.hood)
            Doodle(-34, 16, -36, -2, -29, -22, -14, -37).draw(.hoodEdge)
            Blob(-6, -32, 12, -31, 27, -17, 30, 6, 23, 30, 0, 37, -23, 30, -30, 6, -25, -18).paint(.hoodDark)
            ZStack {
                Blob(-17, -24, 17, -24, 27, -4, 23, 30, 0, 40, -23, 30, -27, -4).paint(.skinShade, line: 0)
                Blob(-27, 4, -14, -3, 0, 2, 14, -3, 27, 4, 23, 36, -23, 36).paint(.skinLit, line: 0)
                Blob(-34, -40, 34, -40, 32, -12, 24, -8, 19, -14, 13, -5, 6, -13, -1, -4, -8, -13, -15, -5, -20, -13, -30, -6).paint(.hair, line: 0)
            }
            .clipShape(Blob(-6, -32, 12, -31, 27, -17, 30, 6, 23, 30, 0, 37, -23, 30, -30, 6, -25, -18))
            Doodle(4, -31, 8, -41, 15, -39).draw(.hair)
            Eye(size: 17, lid: 0.3, lidColor: .lidSkin, lookX: 0, lookY: 2.5, blinks: blinks)
                .offset(x: -13, y: 3)
            Eye(size: 17, lid: 0.3, lidColor: .lidSkin, lookX: 0, lookY: 2.5, blinks: blinks)
                .offset(x: 13, y: 3)
            // 只是感冒
            Blob(-27, 13, -10, 12, 0, 10, 10, 12, 27, 13, 28, 26, 16, 40, 0, 43, -16, 40, -28, 26).paint(.mask)
            ZStack {
                Blob(-30, 30, 0, 24, 30, 30, 30, 52, -30, 52).paint(.maskLit, line: 0)
                Doodle(-18, 21, 0, 18, 18, 21).draw(.maskFold, line: 2.2)
                Doodle(-18, 28, 0, 26, 18, 28).draw(.maskFold, line: 2.2)
            }
            .clipShape(Blob(-27, 13, -10, 12, 0, 10, 10, 12, 27, 13, 28, 26, 16, 40, 0, 43, -16, 40, -28, 26))
            // 手機
            Blob(-19, 43, 19, 43, 22, 45, 22, 70, -22, 70, -22, 45).paint(.hoodDark)
            Doodle(-16, 45.6, 16, 45.6).draw(.phone, line: 2.5)
        }
    }
}

// 奶蛙：笑到眼淚用噴的
struct FrogFace: View {
    var body: some View {
        ZStack {
            Color.pond
            Doodle(38.8, 7.8, 52.9, 10.7).draw(.pondLight, line: 5)
            Doodle(26.7, 29.2, 36.5, 39.8).draw(.pondLight, line: 5)
            Doodle(4.5, 39.3, 6.1, 53.6).draw(.pondLight, line: 5)
            Doodle(-19.4, 34.5, -26.6, 47).draw(.pondLight, line: 5)
            Doodle(-36, 16.5, -49.1, 22.4).draw(.pondLight, line: 5)
            Doodle(-38.8, -7.8, -52.9, -10.7).draw(.pondLight, line: 5)
            Doodle(-26.7, -29.2, -36.5, -39.8).draw(.pondLight, line: 5)
            Doodle(-4.5, -39.3, -6.1, -53.6).draw(.pondLight, line: 5)
            Doodle(19.4, -34.5, 26.6, -47).draw(.pondLight, line: 5)
            Doodle(36, -16.5, 49.1, -22.4).draw(.pondLight, line: 5)
            // 笑到頭往後仰
            Blob(-30.6, 36, 30.6, 36, 41.4, 63, -41.4, 63).paint(.frog)
            Blob(-30.6, -36, -16.2, -39.6, -5.4, -28.8, -7.2, -12.6, -27, -9, -37.8, -21.6).paint(.frog)
            Blob(30.6, -39.6, 16.2, -41.4, 5.4, -29.7, 7.2, -12.6, 27, -10.8, 37.8, -25.2).paint(.frog)
            Blob(-19.8, -23.4, 19.8, -25.2, 37.8, -14.4, 45, 10.8, 36, 34.2, 0, 45, -36, 34.2, -45, 10.8, -37.8, -12.6).paint(.frog)
            ZStack {
                Blob(-54, 27, -30.6, 27, 0, 41.4, 30.6, 27, 54, 27, 45, 57.6, -45, 57.6).paint(.frogDark, line: 0)
                Ellipse().spot(.frogLight, w: 23.4, h: 6.3, x: -12.6, y: -18, angle: -4)
            }
            .clipShape(Blob(-19.8, -23.4, 19.8, -25.2, 37.8, -14.4, 45, 10.8, 36, 34.2, 0, 45, -36, 34.2, -45, 10.8, -37.8, -12.6))
            Blob(-28.8, -19.8, -21.6, -25.2, -7.2, -23.4, -5.4, -14.4, -27, -12.6).paint(.frog, line: 0)
            Blob(28.8, -21.6, 21.6, -27, 7.2, -25.2, 5.4, -14.4, 27, -12.6).paint(.frog, line: 0)
            // 眼睛笑到瞇起來
            Doodle(-28.8, -28.8, -21.6, -26.1, -12.6, -21.6).draw(.ink, line: 4)
            Doodle(-12.6, -21.6, -21.6, -19.8, -28.8, -15.3).draw(.ink, line: 4)
            Doodle(29.7, -30.6, 21.6, -27, 12.6, -22.5).draw(.ink, line: 4)
            Doodle(12.6, -22.5, 21.6, -20.7, 29.7, -16.2).draw(.ink, line: 4)
            Ellipse().spot(.cheek, w: 13.5, h: 9, x: -33.3, y: 1.8, angle: -10)
            Ellipse().spot(.cheek, w: 13.5, h: 9, x: 34.2, y: 0.9, angle: 10)
            Ellipse().spot(.frogDark, w: 2.7, h: 3.6, x: -3.6, y: -9, angle: 10)
            Ellipse().spot(.frogDark, w: 2.7, h: 3.6, x: 3.6, y: -9.5, angle: -10)
            // 一圈牛奶
            Blob(-28.8, -3.6, -12.6, -6.3, 0, -2.7, 12.6, -7.2, 29.7, -4.5, 34.2, 12.6, 21.6, 37.8, 10.8, 39.6, 7.2, 45.9, 2.7, 39.6, -19.8, 37.8, -33.3, 14.4).paint(.milk, line: 0)
            Blob(-25.2, 1.8, 0, 6.3, 25.2, 0.9, 29.7, 7.2, 21.6, 30.6, 0, 37.8, -21.6, 30.6, -29.7, 8.1).paint(.mouth)
            ZStack {
                Ellipse().spot(.tongue, w: 34.2, h: 19.8, x: 2.7, y: 32.4)
                Doodle(2.7, 25.2, 3.6, 32.4).draw(.cheek, line: 2)
            }
            .clipShape(Blob(-25.2, 1.8, 0, 6.3, 25.2, 0.9, 29.7, 7.2, 21.6, 30.6, 0, 37.8, -21.6, 30.6, -29.7, 8.1))
            // 眼淚用噴的
            Blob(-35.5, -16.6, -41.1, -11.2, -44.7, -10.3, -46.5, -15.4, -43.3, -17).paint(.tear, line: 2)
            Blob(-39, -5.4, -43, 1.3, -46.3, 3, -49.3, -1.4, -46.6, -3.9).paint(.tear, line: 2)
            Blob(36.4, -17.5, 44.2, -17.9, 47.4, -16.3, 45.6, -11.2, 42, -12.1).paint(.tear, line: 2)
            Blob(39.9, -6.3, 47.5, -4.8, 50.2, -2.3, 47.2, 2.1, 43.9, 0.4).paint(.tear, line: 2)
        }
    }
}

// 屎瑞克：只肯露半張臉的獸人
struct OrcFace: View {
    let blinks: Bool

    var body: some View {
        ZStack {
            Color.cave
            Blob(-60, 20, -30, 8, 30, 8, 60, 20, 60, 70, -60, 70).paint(.caveDark, line: 0)
            // 臭味
            Doodle(-36, -10, -32, -14, -39, -18, -33, -23, -36, -27).draw(.poopLight, line: 2.5)
            Doodle(38, -10, 34, -14, 41, -18, 35, -23, 38, -27).draw(.poopLight, line: 2.5)
            Blob(-34, 14, -50, -6, -56, 2, -50, 30, -32, 38).paint(.orc)
            Blob(-38, 18, -46, 6, -47, 18, -39, 30).paint(.orcDark, line: 0)
            Blob(34, 14, 50, -6, 56, 2, 50, 30, 32, 38).paint(.orc)
            Blob(38, 18, 46, 6, 47, 18, 39, 30).paint(.orcDark, line: 0)
            Blob(-24, -4, 24, -4, 36, 10, 37, 40, 34, 80, -34, 80, -37, 40, -36, 10).paint(.orc)
            ZStack {
                Blob(-46, -6, -26, -6, -32, 30, -30, 80, -50, 80).paint(.orcDark, line: 0)
                Ellipse().spot(.orcLight, w: 22, h: 7, x: 16, y: 4, angle: 8)
            }
            .clipShape(Blob(-24, -4, 24, -4, 36, 10, 37, 40, 34, 80, -34, 80, -37, 40, -36, 10))
            // 頭上那坨是髮型
            Blob(-24, -13, 24, -13, 33, -5, 28, 5, 0, 8, -28, 5, -33, -5).paint(.poop)
            Blob(-17, -26, 17, -26, 25, -18, 20, -9, 0, -7, -20, -9, -25, -18).paint(.poop)
            Blob(-9, -36, -3, -46, 8, -49, 4, -41, 13, -34, 15, -26, 8, -21, -8, -21, -15, -27).paint(.poop)
            Doodle(-24, -6, -18, -9, -10, -9.5).draw(.poopLight, line: 2.8)
            Doodle(-17, -19, -12, -21.5, -6, -22).draw(.poopLight, line: 2.8)
            Doodle(-7, -31, -3, -35).draw(.poopLight, line: 2.5)
            Doodle(6, 2.5, 18, 1.5, 25, -2).draw(.poopDark, line: 2.5)
            Doodle(6, -12, 13, -13, 18, -16).draw(.poopDark, line: 2.5)
            Eye(size: 23, lid: 0.5, lidColor: .lidOrc, lookX: 4, lookY: 3.5, blinks: blinks)
                .rotationEffect(.degrees(4))
                .offset(x: -17, y: 24)
            Eye(size: 23, lid: 0.42, lidColor: .lidOrc, lookX: 4, lookY: 3.5, blinks: blinks)
                .rotationEffect(.degrees(-4))
                .offset(x: 17, y: 24)
            Blob(-31, 10, -20, 9, -5, 16, -6, 20, -20, 17, -31, 16).paint(.ink, line: 0)
            Blob(31, 6, 20, 5, 5, 14, 6, 18, 20, 13, 31, 12).paint(.ink, line: 0)
            Doodle(-25, 37.5, -18, 39.5, -11, 37).draw(.eyeBag, line: 2.4)
            Doodle(11, 37, 18, 39.5, 25, 37.5).draw(.eyeBag, line: 2.4)
            Blob(-23, 54, -22, 43, -18, 36, -14, 43, -12, 54).paint(.tusk, line: 2.5)
            Blob(23, 54, 22, 43, 18, 36, 14, 43, 12, 54).paint(.tusk, line: 2.5)
            Blob(-6, 33, 6, 33, 12, 40, 7, 46, -7, 46, -12, 40).paint(.orcLight, line: 2.5)
            Ellipse().spot(.orcDark, w: 3, h: 2.5, x: -4.5, y: 41.5)
            Ellipse().spot(.orcDark, w: 3, h: 2.5, x: 4.5, y: 41.5)
            // 蒼蠅
            Ellipse().spot(.white, w: 5, h: 3, x: 29, y: -25, angle: -10, line: 1)
            Ellipse().spot(.white, w: 5, h: 3, x: 33, y: -25, angle: 50, line: 1)
            Ellipse().spot(.ink, w: 5, h: 4, x: 31, y: -22, angle: 20)
            Ellipse().spot(.white, w: 5, h: 3, x: -27, y: -35, angle: -55, line: 1)
            Ellipse().spot(.white, w: 5, h: 3, x: -23, y: -35, angle: 5, line: 1)
            Ellipse().spot(.ink, w: 5, h: 4, x: -25, y: -32, angle: -25)
        }
    }
}

// 貓神：臉離鏡頭太近的貓
struct CatFace: View {
    let blinks: Bool

    var body: some View {
        ZStack {
            Color.room
            // 耳朵很小，因為臉離鏡頭太近
            Blob(-44, -20, -42, -52, -33, -50, -14, -32).paint(.furBrown)
            Blob(-37, -28, -37, -43, -32, -42, -22, -32).paint(.earPink, line: 0)
            Blob(44, -20, 42, -52, 33, -50, 14, -32).paint(.furOrange)
            Blob(37, -28, 37, -43, 32, -42, 22, -32).paint(.earPink, line: 0)
            Blob(-26, -38, 26, -38, 48, -22, 54, 10, 44, 46, 0, 64, -44, 46, -54, 10, -48, -22).paint(.fur)
            ZStack {
                Blob(-70, -60, -8, -60, -5, -24, -9, 0, -24, 18, -44, 20, -70, 18).paint(.furBrown, line: 0)
                Blob(70, -60, 8, -60, 5, -24, 9, 0, 24, 18, 44, 20, 70, 18).paint(.furOrange, line: 0)
                Doodle(-24, -36, -21.5, -28).draw(.furDark, line: 3.5)
                Doodle(24, -36, 21.5, -28).draw(.furRust, line: 3.5)
                Doodle(-34, -30, -29.5, -22).draw(.furDark, line: 3.5)
                Doodle(34, -30, 29.5, -22).draw(.furRust, line: 3.5)
                Doodle(-14, -37, -13.5, -29).draw(.furDark, line: 3.5)
                Doodle(14, -37, 13.5, -29).draw(.furRust, line: 3.5)
                Blob(-40, 46, 0, 52, 40, 46, 30, 70, -30, 70).paint(.furShade, line: 0)
            }
            .clipShape(Blob(-26, -38, 26, -38, 48, -22, 54, 10, 44, 46, 0, 64, -44, 46, -54, 10, -48, -22))
            Doodle(-26, -37.5, 26, -37.5).draw(.ink, line: 0.1)
            Eye(size: 29, lid: 0.3, lidColor: .lidBrown, iris: .catEye, lookX: 4.5, lookY: 2.5, blinks: blinks)
                .rotationEffect(.degrees(-4))
                .offset(x: -24, y: -8)
            Eye(size: 32, lid: 0.36, lidColor: .lidOrange, iris: .catEye, lookX: -4, lookY: 3, blinks: blinks)
                .rotationEffect(.degrees(5))
                .offset(x: 24, y: -9)
            // 鼻子貼到鏡頭
            Blob(0, 14, -14, 14, -29, 22, -28, 40, -12, 44, 0, 40, 12, 44, 28, 40, 29, 22, 14, 14).paint(.fur)
            Blob(-14, 6, 0, 4, 14, 6, 17, 14, 5, 25, -5, 25, -17, 14).paint(.nose)
            Ellipse().spot(.noseLight, w: 9, h: 4, x: -6, y: 10, angle: -12)
            Ellipse().spot(.noseDark, w: 4, h: 3, x: -6.5, y: 17, angle: 25)
            Ellipse().spot(.noseDark, w: 4, h: 3, x: 6.5, y: 17, angle: -25)
            Doodle(0, 24, 0, 30).draw(.ink)
            Doodle(-13, 32, -8, 38, 0, 30).draw(.ink)
            Doodle(13, 32, 8, 38, 0, 30).draw(.ink)
            Ellipse().spot(.furDark, w: 2, h: 2, x: -20, y: 27)
            Ellipse().spot(.furDark, w: 2, h: 2, x: 20, y: 27)
            Ellipse().spot(.furDark, w: 2, h: 2, x: -22, y: 33)
            Ellipse().spot(.furDark, w: 2, h: 2, x: 22, y: 33)
            Ellipse().spot(.furDark, w: 2, h: 2, x: -16, y: 30)
            Ellipse().spot(.furDark, w: 2, h: 2, x: 16, y: 30)
            Doodle(-26, 28, -38, 25, -50, 27).draw(.ink, line: 1.6)
            Doodle(-26, 33, -38, 34, -49, 39).draw(.ink, line: 1.6)
            Doodle(26, 28, 38, 25, 50, 27).draw(.ink, line: 1.6)
            Doodle(26, 33, 38, 34, 49, 39).draw(.ink, line: 1.6)
        }
    }
}

// 一顆眼睛。lid 是眼皮蓋住多少，lookX、lookY 是往哪裡看，blinks 會眨眼
struct Eye: View {
    let size: CGFloat
    let lid: CGFloat
    let lidColor: Color
    var iris: Color = .white
    var lookX: CGFloat = 0
    var lookY: CGFloat = 0
    var blinks = false
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        ZStack {
            Color.white
            Ellipse().spot(iris, w: size * 0.8, h: size * 0.8, x: lookX * 0.7, y: lookY * 0.7)
            Ellipse().spot(.ink, w: size * 0.46, h: size * 0.46, x: lookX, y: lookY)
            Ellipse().spot(.white, w: size * 0.14, h: size * 0.14, x: lookX + size * 0.08, y: lookY - size * 0.07)
            Rectangle().spot(lidColor, w: size, h: size * lid, x: 0, y: size * (lid - 1) / 2)
            Rectangle().spot(.ink, w: size, h: 2.5, x: 0, y: size * (lid - 0.5))
        }
        .frame(width: size, height: size)
        .clipShape(.circle)
        .overlay {
            Circle().stroke(Color.ink, lineWidth: 2.5)
        }
        .phaseAnimator(blinks && !reduceMotion ? [false, true] : [false]) { view, isClosed in
            view.scaleEffect(y: isClosed ? 0.1 : 1)
        } animation: { isClosed in
            isClosed ? .easeIn(duration: 0.1).delay(2.5) : .easeOut(duration: 0.15)
        }
    }
}

// 把點連成圓滑的封閉形狀：數字兩個一組，是每個點的 x 和 y
nonisolated struct Blob: Shape {
    let numbers: [CGFloat]

    init(_ numbers: CGFloat...) {
        self.numbers = numbers
    }

    func path(in rect: CGRect) -> Path {
        let points = makePoints(numbers, in: rect)
        return Path { path in
            path.move(to: middle(points[points.count - 1], points[0]))
            for i in points.indices {
                let next = points[(i + 1) % points.count]
                path.addQuadCurve(to: middle(points[i], next), control: points[i])
            }
            path.closeSubpath()
        }
    }

    // 上色，再描黑邊；line 是 0 就不描
    @MainActor
    func paint(_ color: Color, line: CGFloat = 3) -> some View {
        fill(color)
            .overlay(stroke(Color.ink, style: StrokeStyle(lineWidth: line, lineJoin: .round)).opacity(line > 0 ? 1 : 0))
    }
}

// 把點連成一條圓滑的線
nonisolated struct Doodle: Shape {
    let numbers: [CGFloat]

    init(_ numbers: CGFloat...) {
        self.numbers = numbers
    }

    func path(in rect: CGRect) -> Path {
        let points = makePoints(numbers, in: rect)
        return Path { path in
            path.move(to: points[0])
            for i in points.indices.dropFirst().dropLast() {
                let isLast = i == points.count - 2
                path.addQuadCurve(to: isLast ? points[i + 1] : middle(points[i], points[i + 1]), control: points[i])
            }
            if points.count == 2 {
                path.addLine(to: points[1])
            }
        }
    }

    @MainActor
    func draw(_ color: Color, line: CGFloat = 3) -> some View {
        stroke(color, style: StrokeStyle(lineWidth: line, lineCap: .round, lineJoin: .round))
    }
}

nonisolated private func makePoints(_ numbers: [CGFloat], in rect: CGRect) -> [CGPoint] {
    stride(from: 0, to: numbers.count - 1, by: 2).map { i in
        CGPoint(x: rect.midX + numbers[i], y: rect.midY + numbers[i + 1])
    }
}

nonisolated private func middle(_ a: CGPoint, _ b: CGPoint) -> CGPoint {
    CGPoint(x: (a.x + b.x) / 2, y: (a.y + b.y) / 2)
}

// 橢圓和長方形都要上色、調大小、放位置，寫成 extension 就不用一直重複
extension Shape {
    func spot(_ color: Color, w: CGFloat, h: CGFloat, x: CGFloat, y: CGFloat, angle: Double = 0, line: CGFloat = 0) -> some View {
        fill(color)
            .overlay(stroke(Color.ink, lineWidth: line).opacity(line > 0 ? 1 : 0))
            .frame(width: w, height: h)
            .rotationEffect(.degrees(angle))
            .offset(x: x, y: y)
    }
}

extension Color {
    static let ink = Color(red: 0.11, green: 0.10, blue: 0.11)
    static let night = Color(red: 0.22, green: 0.30, blue: 0.58)
    static let nightGlow = Color(red: 0.42, green: 0.56, blue: 0.88)
    static let hood = Color(red: 0.22, green: 0.24, blue: 0.31)
    static let hoodEdge = Color(red: 0.46, green: 0.54, blue: 0.74)
    static let hoodDark = Color(red: 0.10, green: 0.11, blue: 0.16)
    static let skinShade = Color(red: 0.88, green: 0.70, blue: 0.60)
    static let skinLit = Color(red: 0.96, green: 0.80, blue: 0.68)
    static let hair = Color(red: 0.10, green: 0.09, blue: 0.12)
    static let mask = Color(red: 0.72, green: 0.82, blue: 0.92)
    static let maskLit = Color(red: 0.93, green: 0.98, blue: 1.00)
    static let maskFold = Color(red: 0.55, green: 0.67, blue: 0.80)
    static let phone = Color(red: 0.80, green: 0.95, blue: 1.00)
    static let pond = Color(red: 0.36, green: 0.74, blue: 0.72)
    static let pondLight = Color(red: 0.55, green: 0.86, blue: 0.82)
    static let frog = Color(red: 1.00, green: 0.80, blue: 0.20)
    static let frogLight = Color(red: 1.00, green: 0.91, blue: 0.50)
    static let frogDark = Color(red: 0.89, green: 0.58, blue: 0.10)
    static let mouth = Color(red: 0.42, green: 0.08, blue: 0.14)
    static let tongue = Color(red: 0.96, green: 0.50, blue: 0.50)
    static let cheek = Color(red: 0.98, green: 0.56, blue: 0.42)
    static let tear = Color(red: 0.62, green: 0.87, blue: 1.00)
    static let milk = Color(red: 1.00, green: 0.99, blue: 0.95)
    static let cave = Color(red: 0.97, green: 0.52, blue: 0.44)
    static let caveDark = Color(red: 0.88, green: 0.38, blue: 0.34)
    static let orc = Color(red: 0.37, green: 0.62, blue: 0.42)
    static let orcLight = Color(red: 0.52, green: 0.75, blue: 0.50)
    static let orcDark = Color(red: 0.22, green: 0.42, blue: 0.30)
    static let eyeBag = Color(red: 0.42, green: 0.32, blue: 0.46)
    static let poop = Color(red: 0.47, green: 0.28, blue: 0.17)
    static let poopLight = Color(red: 0.70, green: 0.47, blue: 0.32)
    static let poopDark = Color(red: 0.33, green: 0.18, blue: 0.11)
    static let tusk = Color(red: 1.00, green: 0.96, blue: 0.84)
    static let room = Color(red: 0.76, green: 0.66, blue: 1.00)
    static let fur = Color(red: 1.00, green: 0.98, blue: 0.95)
    static let furShade = Color(red: 0.88, green: 0.83, blue: 0.84)
    static let furBrown = Color(red: 0.60, green: 0.46, blue: 0.35)
    static let furDark = Color(red: 0.38, green: 0.28, blue: 0.21)
    static let furOrange = Color(red: 0.96, green: 0.63, blue: 0.28)
    static let furRust = Color(red: 0.78, green: 0.42, blue: 0.14)
    static let earPink = Color(red: 0.98, green: 0.70, blue: 0.68)
    static let nose = Color(red: 0.94, green: 0.50, blue: 0.52)
    static let noseDark = Color(red: 0.66, green: 0.25, blue: 0.31)
    static let noseLight = Color(red: 1.00, green: 0.76, blue: 0.75)
    static let catEye = Color(red: 0.68, green: 0.82, blue: 0.40)
    static let lidBrown = Color(red: 0.50, green: 0.37, blue: 0.27)
    static let lidOrange = Color(red: 0.84, green: 0.50, blue: 0.18)
    static let lidOrc = Color(red: 0.25, green: 0.47, blue: 0.33)
    static let lidSkin = Color(red: 0.68, green: 0.50, blue: 0.46)
}

#Preview {
    HStack {
        Avatar(person: .hao, size: 80, blinks: true)
        Avatar(person: .naiwa, size: 80, blinks: true)
        Avatar(person: .shirui, size: 80, blinks: true)
        Avatar(person: .maoshen, size: 80, blinks: true)
    }
}
