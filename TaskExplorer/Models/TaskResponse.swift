//
//  TaskResponse.swift
//  TaskExplorer
//
//  Created by Mochamad Nurkhayal Kadafi on 21/05/26.
//

import Foundation

struct TaskResponse: Decodable {
    let id: Int?
    let userId: Int?
    let title: String?
    let completed: Bool?
    
    func toDomain() -> TaskModel? {
        guard let id,
              let title,
              let completed
        else {
            return nil
        }
        
        return TaskModel(
            id: id,
            title: title,
            completed: completed
        )
    }
}
