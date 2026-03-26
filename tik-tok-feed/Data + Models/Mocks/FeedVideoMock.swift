//
//  FeedViedeoMock.swift
//  tik_tok_clone
//
//  Created by Sasha Myshkina on 26/01/2026.
//

import Foundation

extension FeedVideo {

    static func mock(id: Int = 0,
                     audio: FeedVideoAudio = .mock(),
                     author: VideoCreator = .mock(),
                     videoURL: URL = URL(string: "https://www.youtube.com/shorts/hKwrn5-7FjQ")!,
                     date: Date = Date(),
                     locationName: String? = "GAIL's - Blackheath, London",
                     caption: String = "Can you tell I'm new to Tik Tok? I hardly use any social media now that I am a grown-up.",
                     numberOfLikes: Int = 100,
                     numberOfComments: Int = 20,
                     numberOfSaves: Int = 20,
                     numberOfShares: Int = 200) -> FeedVideo {
        FeedVideo(id: id, audio: audio, author: author, videoURL: videoURL, date: date, locationName: locationName, caption: caption, numberOfLikes: numberOfLikes, numberOfComments: numberOfComments, numberOfSaves: numberOfSaves, numberOfShares: numberOfShares)
    }
}
