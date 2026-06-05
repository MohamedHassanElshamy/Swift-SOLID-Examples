import Foundation

protocol Playable {
    func play()
    func pause()
}

protocol Recordable {
    func record()
}

protocol Exportable {
    func export()
}

final class AudioPlayer: Playable {
    func play() {
        print("Play audio")
    }

    func pause() {
        print("Pause audio")
    }
}

final class AudioRecorder: Recordable {
    func record() {
        print("Record audio")
    }
}

func runInterfaceSegregationExample() {
    print("=== Interface Segregation Principle ===")
    let player = AudioPlayer()
    player.play()
    player.pause()

    let recorder = AudioRecorder()
    recorder.record()
    print()
}
