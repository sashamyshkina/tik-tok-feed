//
//  VideoCreator.swift
//  tik_tok_clone
//
//  Created by Sasha Myshkina on 26/01/2026.
//

import Foundation

struct VideoCreator: Decodable {
    
    enum CodingKeys: String, CodingKey {
        case id
        case name
        case avatarName = "avatar_name"
    }

    let id: Int
    let name: String
    let avatarName: String?
    
    // MARK: - Init
    
    init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        id = try container.decode(Int.self, forKey: .id)
        name = try container.decode(String.self, forKey: .name)
        avatarName = try container.decode(String.self, forKey: .avatarName)
    }
    
    init(id: Int, name: String, avatarName: String?) {
        self.id = id
        self.name = name
        self.avatarName = avatarName
    }
}
