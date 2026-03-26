//
//  VideoDescriptionView.swift
//  tik_tok_clone
//
//  Created by Sasha Myshkina on 26/01/2026.
//

import SwiftUI

struct VideoDescriptionView: View {
    
    // MARK: - Properties
    
    private let feedVideo: FeedVideo
    
    // MARK: - Init
    
    init(feedVideo: FeedVideo) {
        self.feedVideo = feedVideo
    }
    
    // MARK: - Body
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            locationTitle
            authorTitle
            caption
        }
    }

    private var authorTitle: some View {
        Text(feedVideo.author.name)
            .foregroundStyle(.white)
            .font(.system(size: 20).bold())
    }
    
    private var caption: some View {
        Text(feedVideo.caption)
            .foregroundStyle(.white)
            .font(.system(size: 16))
            .lineLimit(2)
    }
    
    @ViewBuilder
    private var locationTitle: some View {
        if let locationName = feedVideo.locationName {
            HStack {
                Image(systemName: "mappin.and.ellipse")
                    .padding(2)
                    .background(Color.mint)
                    .foregroundStyle(.white)
                    .cornerRadius(4)

                Text(locationName)
                    .foregroundStyle(.white)
                    .bold()
                    .lineLimit(1)
            }
            .font(.system(size: 12))
            .padding(EdgeInsets(top: 5, leading: 6, bottom: 5, trailing: 10))
            .background(Color.gray.opacity(0.6))
            .cornerRadius(6)
        }
    }
}

// MARK: - Previews

#Preview {
    VideoDescriptionView(feedVideo: .mock())
        .preferredColorScheme(.dark)
}
