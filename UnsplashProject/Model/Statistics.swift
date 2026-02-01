//
//  Statistics.swift
//  UnsplashProject
//
//  Created by jsrudy on 2/1/26.
//

import Foundation

struct PhotoStatistics: Decodable {
    let id: String
    let downloads: StatValue
    let views: StatValue
}

struct StatValue: Decodable {
    let total: Int
}
