//
//  TikTokVideoView.swift
//  tik_tok_clone
//
//  Created by Sasha Myshkina on 30/01/2026.
//

import AVKit
import SwiftUI

struct TikTokVideoView: View {
    
    // MARK: - Properties
    
    private let video: FeedVideo
    
    private let player: AVPlayer
    
    private let isDisplaying: Bool
    
    // MARK: - Init
    
    init(video: FeedVideo, isDisplayed: Bool) {
        self.video = video
        self.isDisplaying = isDisplayed
        self.player = AVPlayer(url: video.videoURL)
    }
    
    // MARK: - Body
    
    var body: some View {
        GeometryReader { proxy in
            ZStack(alignment: .bottom) {
                TikTokPlayer(player: player)
                    .overlay(
                        Color.clear
                            .contentShape(Rectangle())
                            .onTapGesture {
                                player.timeControlStatus == .playing ? pause() : play()
                            }
                    )
                infoView
            }
            .frame(width: proxy.size.width, height: proxy.size.height)
            .onAppear {
                if isDisplaying {
                    play()
                }
            }
            .onChange(of: isDisplaying) { oldValue, newValue in
                newValue == true ? play() : pause()
            }
        }
    }
    
    private var infoView: some View {
        HStack(alignment: .bottom, spacing: 0) {
            VideoDescriptionView(feedVideo: video)
            Spacer()
            VideoControlsView(feedVideo: video)
        }
        .padding(10)
    }

    func play() {
        player.play()
    }
    
    func pause() {
        player.pause()
    }
}

// MARK: - Previews

#Preview {
    TikTokVideoView(video: .mock(), isDisplayed: false)
}
