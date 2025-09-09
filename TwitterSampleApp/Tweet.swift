//
//  Tweet.swift
//  TwitterSampleApp
//
//  Created by 山田健輔 on 2025/09/01.
//

import Foundation

struct Tweet {
    let id : UUID = UUID()
    var username: String
    var body: String
    var createdAt: Date
    
    var dateString: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy/MM/dd HH:mm"
        return formatter.string(from: createdAt)
    }
}
