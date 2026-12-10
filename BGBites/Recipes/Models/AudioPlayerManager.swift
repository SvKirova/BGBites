import AVFoundation

final class AudioPlayerManager {
    static let shared = AudioPlayerManager()
    private var player: AVAudioPlayer?

    func playAudio(named fileName: String) {
        guard let url = Bundle.main.url(forResource: fileName, withExtension: "wav") else {
            print("Audio file not found: \(fileName).wav")
            return
        }

        DispatchQueue.global(qos: .userInitiated).async { [weak self] in
            do {
                let session = AVAudioSession.sharedInstance()
                try session.setCategory(.playback, mode: .default)
                try session.setActive(true)

                let newPlayer = try AVAudioPlayer(contentsOf: url)
                newPlayer.prepareToPlay()
                newPlayer.play()

                DispatchQueue.main.async {
                    self?.player = newPlayer
                }
            } catch {
                print("Error playing audio: \(error)")
            }
        }
    }
}
