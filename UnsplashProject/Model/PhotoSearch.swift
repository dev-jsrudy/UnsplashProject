//
//  PhotoSearch.swift
//  UnsplashProject
//
//  Created by jsrudy on 1/26/26.
//

import Foundation

struct PhotoSearch: Codable {
    let total: Int
    let total_pages: Int
    let results: [Photo]
}

struct Photo: Codable {
    let id: String
    let created_at: String
    let width: Int
    let height: Int
    let urls: PhotoURL
    let likes: Int
    let user: PhotoUser
}

struct PhotoURL: Codable {
    let raw: String
    let small: String
}

struct PhotoUser: Codable {
    let name: String
}
