//
//  FeedVideoAudioMock.swift
//  tik_tok_clone
//
//  Created by Sasha Myshkina on 26/01/2026.
//

import Foundation

extension FeedVideoAudio {

    static func mock(id: Int = 0, title: String = "Original audio", iconName: String? = nil) -> FeedVideoAudio {
        FeedVideoAudio(id: id, title: title, iconName: iconName)
    }
}
