//
//  TikTikFeedView.swift
//  tik_tok_clone
//
//  Created by Sasha Myshkina on 27/01/2026.
//

import AVKit
import SwiftUI

struct TikTokFeedView: View {
    
    // MARK: - Properties
    
    @Environment(FeedDataManager.self) var feedManager
    
    @State private var scrollID: Int? = 0
    
    // MARK: - Body

    var body: some View {
        GeometryReader { geo in
            ScrollView(.vertical) {
                LazyVStack(spacing: 0) {
                    ForEach(feedManager.videos, id: \.id) { video in
                        TikTokVideoView(video: video, isDisplayed: scrollID == video.id)
                            .frame(height: geo.size.height)
                    }
                }
                .scrollTargetLayout()
            }
            .scrollIndicators(.hidden)
            .scrollTargetBehavior(.paging)
            .scrollPosition(id: $scrollID)
        }
        .ignoresSafeArea()
    }
}

// MARK: - Previews

#Preview {
    TikTokFeedView()
        .environment(FeedDataManager())
}
