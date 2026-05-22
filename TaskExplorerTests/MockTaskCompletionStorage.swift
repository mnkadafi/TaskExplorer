//
//  MockTaskCompletionStorage.swift
//  TaskExplorer
//
//  Created by Mochamad Nurkhayal Kadafi on 21/05/26.
//

import Foundation
@testable import TaskExplorer

final class MockTaskCompletionStorage:
    TaskCompletionStorageProtocol {

    var savedStatuses: [Int: Bool] = [:]

    func saveCompletionStatus(
        taskId: Int,
        completed: Bool
    ) {
        savedStatuses[taskId] = completed
    }

    func loadCompletionStatuses() -> [Int : Bool] {
        savedStatuses
    }
}
