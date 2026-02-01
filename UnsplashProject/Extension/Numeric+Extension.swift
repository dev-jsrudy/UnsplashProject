//
//  Numeric+Extension.swift
//  UnsplashProject
//
//  Created by jsrudy on 1/27/26.
//

import Foundation

extension Int {
    var formattedWithComma: String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        return formatter.string(from: NSNumber(value: self)) ?? "\(self)"
    }
}
