//
//  Topic.swift
//  UnsplashProject
//
//  Created by jsrudy on 1/26/26.
//

import Foundation

enum Topic: String, CaseIterable {
    case goldenHour = "golden-hour" // 골든 아워
    case business = "business-work" // 비즈니스 및 업무
    case architecture = "architecture-interior" // 건축 및 인테리어
    
    var title: String {
        switch self {
            case .goldenHour: return "골든 아워"
            case .business: return "비즈니스 및 업무"
            case .architecture: return "건축 및 인테리어"
        }
    }
}
