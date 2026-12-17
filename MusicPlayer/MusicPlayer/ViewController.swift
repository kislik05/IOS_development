//
//  ViewController.swift
//  MusicPlayer
//
//  Created by Тимофей Кислов on 29.10.2026.
//

import UIKit
import AVFoundation

final class ViewController: UIViewController {

    @IBOutlet weak var coverImageView: UIImageView!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var artistLabel: UILabel!
    @IBOutlet weak var playPauseButton: UIButton!

    private let tracks = TrackLibrary.tracks
    private var currentIndex = 0

    // Плеер живёт столько же, сколько экран
    private var player: AVAudioPlayer?

    private var isPlaying: Bool {
        player?.isPlaying ?? false
    }
    //Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        configureAppearance()
        loadTrack(at: currentIndex, autoplay: false)
    }

    private func configureAppearance() {
        coverImageView.contentMode = .scaleAspectFill
        coverImageView.clipsToBounds = true
        coverImageView.layer.cornerRadius = 12
        titleLabel.textAlignment = .center
        artistLabel.textAlignment = .center
    }

    @IBAction func previousTapped(_ sender: UIButton) {
        guard !tracks.isEmpty else { return }
        let shouldAutoplay = isPlaying
        currentIndex = (currentIndex - 1 + tracks.count) % tracks.count
        loadTrack(at: currentIndex, autoplay: shouldAutoplay)
    }

    @IBAction func playPauseTapped(_ sender: UIButton) {
        guard !tracks.isEmpty else { return }
        if isPlaying {
            player?.pause()
            refreshPlayPauseIcon()
        } else if let player = player {
            player.play()
            refreshPlayPauseIcon()
        } else {
            loadTrack(at: currentIndex, autoplay: true)
        }
    }

    @IBAction func nextTapped(_ sender: UIButton) {
        guard !tracks.isEmpty else { return }
        let shouldAutoplay = isPlaying
        currentIndex = (currentIndex + 1) % tracks.count
        loadTrack(at: currentIndex, autoplay: shouldAutoplay)
    }

    private func loadTrack(at index: Int, autoplay: Bool) {
        guard tracks.indices.contains(index) else { return }
        let track = tracks[index]

        titleLabel.text = track.title
        artistLabel.text = track.artist
        coverImageView.image = UIImage(named: track.coverImageName)

        player?.stop()
        player = nil

        if let newPlayer = makePlayer(for: track) {
//            newPlayer.delegate = self
            player = newPlayer

            if autoplay {
                newPlayer.play()
            }
        }
        refreshPlayPauseIcon()
    }

    private func makePlayer(for track: Track) -> AVAudioPlayer? {
        guard let url = Bundle.main.url(forResource: track.fileName, withExtension: track.fileExtension) else {
            let message = "\(track.fileName).\(track.fileExtension) не найден в bundle приложения."
            print("⚠️ Audio file not found in bundle: \(message)")
            presentAlert("Audio file missing", message: message)
            return nil
        }

        do {
            let audioPlayer = try AVAudioPlayer(contentsOf: url)
            audioPlayer.prepareToPlay()
            return audioPlayer
        } catch {
            print("⚠️ Failed to load audio: \(error)")
            presentAlert("Cannot play track", message: error.localizedDescription)
            return nil
        }
    }

    private func refreshPlayPauseIcon() {
        let symbolName = isPlaying ? "pause.fill" : "play.fill"
        let config = UIImage.SymbolConfiguration(pointSize: 30, weight: .semibold)
        let image = UIImage(systemName: symbolName, withConfiguration: config)
        playPauseButton.setImage(image, for: .normal)
    }

    private func presentAlert(_ title: String, message: String) {
        guard presentedViewController == nil else { return }
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}
extension ViewController: AVAudioPlayerDelegate {
    func audioPlayerDidFinishPlaying(_ player: AVAudioPlayer, successfully flag: Bool) {
        guard !tracks.isEmpty else { return }
        currentIndex = (currentIndex + 1) % tracks.count
        loadTrack(at: currentIndex, autoplay: true)
    }
}
