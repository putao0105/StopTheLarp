import AVFoundation

class SoundPlayer {
    private let player = AVPlayer()

    init() {
        // ambient：不會打斷使用者正在聽的音樂，靜音時也不會發出聲音
        try? AVAudioSession.sharedInstance().setCategory(.ambient)
    }

    func play(name: String) {
        if let url = Bundle.main.url(forResource: name, withExtension: "wav") {
            player.replaceCurrentItem(with: AVPlayerItem(url: url))
            player.play()
        }
    }
}
