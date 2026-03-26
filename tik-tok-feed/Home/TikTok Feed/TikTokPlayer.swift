//
//  TikTokPlayer.swift
//  tik_tok_clone
//
//  Created by Sasha Myshkina on 27/01/2026.
//

import AVKit
import SwiftUI

struct TikTokPlayer: UIViewControllerRepresentable {
    
    // MARK: - Properties
    
    var player: AVPlayer
    
    // MARK: - UIViewControllerRepresentable
    
    func makeUIViewController(context: Context) -> AVPlayerViewController {
        let controller = AVPlayerViewController()
        controller.player = player
        controller.showsPlaybackControls = false // Hides the controls
        controller.videoGravity = .resizeAspectFill
        return controller
    }

    func updateUIViewController(_ uiViewController: AVPlayerViewController, context: Context) {
        uiViewController.player = player
    }
}
