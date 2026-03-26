//
//  VideoCreatorMock.swift
//  tik_tok_clone
//
//  Created by Sasha Myshkina on 26/01/2026.
//

import Foundation

extension VideoCreator {

    static func mock(id: Int = 0, name: String = "Sasha M", avatarName: String? = nil) -> VideoCreator {
        VideoCreator(id: id, name: name, avatarName: avatarName)
    }
}
