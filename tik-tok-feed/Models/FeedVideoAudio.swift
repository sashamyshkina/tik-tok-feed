//
//  FeedVideoAudio.swift
//  tik_tok_clone
//
//  Created by Sasha Myshkina on 26/01/2026.
//

import Foundation

struct FeedVideoAudio: Decodable {
    
    enum CodingKeys: String, CodingKey {
        case id
        case title
        case iconName = "icon_name"
    }
    
    let id: Int
    let title: String
    let iconName: String?
    
    // MARK: - Init
    
    init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decode(Int.self, forKey: .id)
        self.title = try container.decode(String.self, forKey: .title)
        self.iconName = try container.decodeIfPresent(String.self, forKey: .iconName)
    }
    
    init(id: Int, title: String, iconName: String?) {
        self.id = id
        self.title = title
        self.iconName = iconName
    }
}
