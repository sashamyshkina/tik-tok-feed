//
//  tik_tok_feedApp.swift
//  tik-tok-feed
//
//  Created by Sasha Myshkina on 25/03/2026.
//

import SwiftUI

@main
struct tik_tok_feedApp: App {
    
    @State var dataManager = FeedDataManager()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(dataManager)
        }
    }
}
