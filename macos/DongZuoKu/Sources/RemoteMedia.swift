import AppKit
import AVFoundation
import Combine
import Foundation

@MainActor
final class PreviewSession: ObservableObject {
    @Published private(set) var posterImage: NSImage?
    @Published private(set) var player: AVPlayer?
    @Published private(set) var posterFailed = false
    @Published private(set) var videoFailed = false
    @Published private(set) var videoReady = false
    @Published private(set) var isLoading = false

    private var posterTask: URLSessionDataTask?
    private var statusObservation: NSKeyValueObservation?
    private var endObserver: NSObjectProtocol?
    private var timeoutWork: DispatchWorkItem?
    private var currentPreview: URL?
    private var currentPoster: URL?

    var previewUnavailable: Bool {
        videoFailed && (posterFailed || posterImage == nil) && !isLoading
    }

    func load(preview: URL?, poster: URL?) {
        if preview == currentPreview, poster == currentPoster, player != nil || posterImage != nil {
            return
        }
        reset()
        currentPreview = preview
        currentPoster = poster
        isLoading = true

        if let poster {
            loadPoster(poster)
        } else {
            posterFailed = true
        }

        if let preview {
            loadVideo(preview)
        } else {
            videoFailed = true
            finishLoadingIfSettled()
        }
    }

    func reset() {
        posterTask?.cancel()
        posterTask = nil
        statusObservation = nil
        timeoutWork?.cancel()
        timeoutWork = nil
        if let endObserver {
            NotificationCenter.default.removeObserver(endObserver)
            self.endObserver = nil
        }
        player?.pause()
        player = nil
        posterImage = nil
        posterFailed = false
        videoFailed = false
        videoReady = false
        isLoading = false
        currentPreview = nil
        currentPoster = nil
    }

    private func loadPoster(_ url: URL) {
        var request = URLRequest(url: url, cachePolicy: .reloadIgnoringLocalCacheData, timeoutInterval: 20)
        request.setValue("DongZuoKu/1.0 (evaluation preview)", forHTTPHeaderField: "User-Agent")
        posterTask = URLSession.shared.dataTask(with: request) { [weak self] data, response, error in
            Task { @MainActor in
                guard let self else { return }
                if let error, (error as NSError).code == NSURLErrorCancelled {
                    return
                }
                let status = (response as? HTTPURLResponse)?.statusCode ?? 0
                if let data, (200..<300).contains(status), let image = NSImage(data: data) {
                    self.posterImage = image
                    self.posterFailed = false
                } else {
                    self.posterImage = nil
                    self.posterFailed = true
                }
                self.finishLoadingIfSettled()
            }
        }
        posterTask?.resume()
    }

    private func loadVideo(_ url: URL) {
        let item = AVPlayerItem(url: url)
        let player = AVPlayer(playerItem: item)
        player.isMuted = true
        player.actionAtItemEnd = .none
        self.player = player

        statusObservation = item.observe(\.status, options: [.initial, .new]) { [weak self] item, _ in
            Task { @MainActor in
                guard let self else { return }
                switch item.status {
                case .readyToPlay:
                    self.timeoutWork?.cancel()
                    self.videoFailed = false
                    self.videoReady = true
                    self.player?.play()
                    self.finishLoadingIfSettled()
                case .failed:
                    self.timeoutWork?.cancel()
                    self.videoFailed = true
                    self.videoReady = false
                    self.player?.pause()
                    self.player = nil
                    self.finishLoadingIfSettled()
                default:
                    break
                }
            }
        }

        endObserver = NotificationCenter.default.addObserver(
            forName: .AVPlayerItemDidPlayToEndTime,
            object: item,
            queue: .main
        ) { [weak player] _ in
            player?.seek(to: .zero)
            player?.play()
        }

        let timeout = DispatchWorkItem { [weak self] in
            Task { @MainActor in
                guard let self, self.player?.currentItem?.status != .readyToPlay else { return }
                self.videoFailed = true
                self.videoReady = false
                self.player?.pause()
                self.player = nil
                self.finishLoadingIfSettled()
            }
        }
        timeoutWork = timeout
        DispatchQueue.main.asyncAfter(deadline: .now() + 18, execute: timeout)
        player.play()
    }

    private func finishLoadingIfSettled() {
        let posterDone = posterImage != nil || posterFailed
        let videoDone = videoReady || videoFailed
        if posterDone && videoDone {
            isLoading = false
        }
    }
}

@MainActor
final class ThumbnailCache {
    static let shared = ThumbnailCache()
    private var images: [URL: NSImage] = [:]
    private var inflight: [URL: [(NSImage?) -> Void]] = [:]

    func image(for url: URL, completion: @escaping (NSImage?) -> Void) {
        if let cached = images[url] {
            completion(cached)
            return
        }
        if inflight[url] != nil {
            inflight[url, default: []].append(completion)
            return
        }
        inflight[url] = [completion]
        var request = URLRequest(url: url, cachePolicy: .returnCacheDataElseLoad, timeoutInterval: 20)
        request.setValue("DongZuoKu/1.0 (evaluation preview)", forHTTPHeaderField: "User-Agent")
        URLSession.shared.dataTask(with: request) { [weak self] data, response, _ in
            let status = (response as? HTTPURLResponse)?.statusCode ?? 0
            let image: NSImage?
            if let data, (200..<300).contains(status) {
                image = NSImage(data: data)
            } else {
                image = nil
            }
            Task { @MainActor in
                guard let self else { return }
                if let image {
                    self.images[url] = image
                }
                let callbacks = self.inflight.removeValue(forKey: url) ?? []
                callbacks.forEach { $0(image) }
            }
        }.resume()
    }
}
