//
//  FeedDataManager.swift
//  tik_tok_clone
//
//  Created by Sasha Myshkina on 28/01/2026.
//

import Foundation

@Observable
class FeedDataManager {
    
    // MARK: - Properties
    
    var videos: [FeedVideo] = []
    
    // MARK: - Init
    
    init() {
        loadVideos()
    }
    
    func loadVideos() {
        guard let url = Bundle.main.url(forResource: "videos", withExtension: "json") else { return }
        do {
            let data = try Data(contentsOf: url)
            let decoder = JSONDecoder()
            let decoded = try decoder.decode([FeedVideo].self, from: data)
            videos = decoded
        } catch {
            print("Failed to decode videos: \(error)")
        }
    }
}
