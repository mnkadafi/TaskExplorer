//
//  TaskModel.swift
//  TaskExplorer
//
//  Created by Mochamad Nurkhayal Kadafi on 21/05/26.
//

import Foundation

struct TaskModel: Decodable, Hashable, Identifiable {
    let id: Int
    let title: String
    var completed: Bool
}
