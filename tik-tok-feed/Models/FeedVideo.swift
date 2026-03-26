//
//  FeedVideo.swift
//  tik_tok_clone
//
//  Created by Sasha Myshkina on 26/01/2026.
//

import Foundation

struct FeedVideo: Decodable {
    
    enum CodingKeys: String, CodingKey {
        case id
        case audio
        case author
        case videoName = "video_name"
        case date
        case locationName = "location_name"
        case caption
        case numberOfLikes = "number_of_likes"
        case numberOfComments = "number_of_comments"
        case numberOfSaves = "number_of_saves"
        case numberOfShares = "number_of_shares"
    }
    
    let id: Int
    let audio: FeedVideoAudio
    let author: VideoCreator
    let videoURL: URL
    let date: Date
    let locationName: String?
    let caption: String
    let numberOfLikes: Int
    let numberOfComments: Int
    let numberOfSaves: Int
    let numberOfShares: Int
    
    // MARK: - Init

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        id = try container.decode(Int.self, forKey: .id)
        audio = try container.decode(FeedVideoAudio.self, forKey: .audio)
        author = try container.decode(VideoCreator.self, forKey: .author)

        let videoURLString = try container.decode(String.self, forKey: .videoName)
        guard let url = Bundle.main.url(forResource: videoURLString, withExtension: "mp4", subdirectory: nil) else {
            throw DecodingError.dataCorruptedError(forKey: .videoName,
                                                   in: container,
                                                   debugDescription: "Invalid URL string.")
        }
        videoURL = url

        let dateString = try container.decode(String.self, forKey: .date)
        let formatter = ISO8601DateFormatter()
        guard let dateValue = formatter.date(from: dateString) else {
            throw DecodingError.dataCorruptedError(forKey: .date,
                                                   in: container,
                                                   debugDescription: "Date string does not match ISO8601 format.")
        }
        date = dateValue

        locationName = try container.decodeIfPresent(String.self, forKey: .locationName)
        caption = try container.decode(String.self, forKey: .caption)
        numberOfLikes = try container.decode(Int.self, forKey: .numberOfLikes)
        numberOfComments = try container.decode(Int.self, forKey: .numberOfComments)
        numberOfSaves = try container.decode(Int.self, forKey: .numberOfSaves)
        numberOfShares = try container.decode(Int.self, forKey: .numberOfShares)
    }
    
    init(id: Int, audio: FeedVideoAudio, author: VideoCreator, videoURL: URL, date: Date, locationName: String?, caption: String, numberOfLikes: Int, numberOfComments: Int, numberOfSaves: Int, numberOfShares: Int) {
        self.id = id
        self.audio = audio
        self.author = author
        self.videoURL = videoURL
        self.date = date
        self.locationName = locationName
        self.caption = caption
        self.numberOfLikes = numberOfLikes
        self.numberOfComments = numberOfComments
        self.numberOfSaves = numberOfSaves
        self.numberOfShares = numberOfShares
    }
}
