//
//  Task.swift
//  Untitled Project 2
//
//  Created by anevtelen MacBook-ja on 2026. 12. 15..
//

import Foundation

struct Task: Identifiable{
    let id = UUID()
    var title: String
    var isCompleted: Bool = false
}
