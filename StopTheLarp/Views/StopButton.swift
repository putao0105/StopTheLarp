import SwiftUI

// 整個故事都在這顆按鈕上：越會，它就越淡，最後按了也沒反應
struct StopButton: View {
    let urgency: Double
    let shakeCount: Int
    let action: () -> Void
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    private let shake: [CGFloat] = [0, -7, 7, -5, 5, 0]

    var body: some View {
        Button(action: action) {
            Text("Stop the larp")
                .font(.subheadline.bold())
                .foregroundStyle(urgency > 0.7 ? Color.white : Color.primary)
                .padding(.horizontal, 16)
                .padding(.vertical, 11)
                .background {
                    ZStack {
                        Capsule().fill(Color(.systemGray5))
                        Capsule().fill(.red).opacity(urgency)
                    }
                }
                .background {
                    Capsule()
                        .stroke(.red, lineWidth: 3)
                        .phaseAnimator([false, true]) { ring, isBig in
                            ring
                                .scaleEffect(isBig ? 1.18 : 1)
                                .opacity(isBig ? 0 : 0.7)
                        } animation: { isBig in
                            isBig ? .easeOut(duration: 1.1) : .linear(duration: 0.01)
                        }
                        .opacity(reduceMotion ? 0 : urgency)
                }
        }
        .buttonStyle(.plain)
        .phaseAnimator(shake, trigger: shakeCount) { button, x in
            button.offset(x: reduceMotion ? 0 : x)
        } animation: { _ in
            .linear(duration: 0.06)
        }
        .animation(.easeInOut(duration: 0.8), value: urgency)
        .sensoryFeedback(.impact, trigger: shakeCount)
        .accessibilityValue(urgency == 0 ? "已經沒反應" : "還是紅的")
    }
}

#Preview {
    @Previewable @State var urgency = 1.0
    @Previewable @State var count = 0
    VStack(spacing: 40) {
        StopButton(urgency: urgency, shakeCount: count) { count += 1 }
        Slider(value: $urgency)
    }
    .padding()
}
