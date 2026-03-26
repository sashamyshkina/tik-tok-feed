//
//  HomeTab.swift
//  tik_tok_clone
//
//  Created by Sasha Myshkina on 26/01/2026.
//

import Foundation

enum HomeTab: Int, Identifiable {
    case explore = 0, following, forYou
    
    var id: Int {
        self.rawValue
    }
    
    var title: String {
        switch self {
            case .explore:
            return "Explore"
            
        case .following:
            return "Following"
            
        case .forYou:
            return "For You"
        }
    }
}
