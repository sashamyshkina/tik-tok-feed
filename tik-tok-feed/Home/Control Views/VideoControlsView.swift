//
//  VideoControlsView.swift
//  tik_tok_clone
//
//  Created by Sasha Myshkina on 26/01/2026.
//

import SwiftUI

enum VideoControlButtonType {
    case like(_ count: Int),
         comment(_ count: Int),
         save(_ count: Int),
         share(_ count: Int)
    
    var iconName: String {
        switch self {
        case .like:
            return "heart.fill"

        case .comment:
            return "ellipsis.message.fill"

        case .save:
            return "bookmark.fill"

        case .share:
            return "arrowshape.turn.up.right.fill"
        }
    }
    
    var count: Int {
        switch self {
        case .like(let count),
             .comment(let count),
             .save(let count),
             .share(let count):
            return count
        }
    }
}

struct VideoControlsView: View {
    
    // MARK: - Properties
    
    private let feedVideo: FeedVideo
    
    // MARK: - Init
    
    init(feedVideo: FeedVideo) {
        self.feedVideo = feedVideo
    }
    
    // MARK: - Body

    var body: some View {
        VStack(alignment: .center, spacing: 20) {
            profileButton
            actionButton(.like(feedVideo.numberOfLikes))
            actionButton(.comment(feedVideo.numberOfComments))
            actionButton(.save(feedVideo.numberOfSaves))
            actionButton(.share(feedVideo.numberOfShares))
            audioView
        }
        .foregroundColor(.white)
    }

    // MARK: - Views

    private var profileButton: some View {
        ZStack(alignment: .bottom) {
            if let image = feedVideo.author.avatarName {
                Image(image)
                    .resizable()
                    .frame(width: 48, height: 48)
                    .cornerRadius(24)
            } else {
                Color.gray
                    .frame(width: 48, height: 48)
                    .cornerRadius(24)
            }
            
            followButton
        }
    }
    
    @ViewBuilder
    private var audioView: some View {
        if let image = feedVideo.audio.iconName {
            Image(image)
                .resizable()
                .frame(width: 48, height: 48)
                .cornerRadius(24)
        } else {
            Color.gray
                .frame(width: 48, height: 48)
                .cornerRadius(24)
        }
    }

    private func actionButton(_ type: VideoControlButtonType) -> some View {
        VStack(spacing: 4) {
            Button {
                
            } label: {
                Image(systemName: type.iconName)
                    .font(.system(size: 26))
            }
            
            Text("\(type.count)")
                .font(.caption.bold())
        }
    }
    
    private var followButton: some View {
        Image(systemName: "plus")
            .resizable()
            .frame(width: 15, height: 15)
            .padding(5)
            .background(Color.pink)
            .cornerRadius(10)
    }
}

// MARK: - Previews

#Preview {
    VideoControlsView(feedVideo: .mock())
        .preferredColorScheme(.dark)
}
