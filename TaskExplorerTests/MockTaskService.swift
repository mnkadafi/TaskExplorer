//
//  MockTaskService.swift
//  TaskExplorer
//
//  Created by Mochamad Nurkhayal Kadafi on 21/05/26.
//

import Foundation
@testable import TaskExplorer

final class MockTaskService: TaskServiceProtocol {

    var tasksToReturn: [TaskModel] = []
    var errorToThrow: Error?

    func fetchTasks() async throws -> [TaskModel] {

        if let errorToThrow {
            throw errorToThrow
        }

        return tasksToReturn
    }
}
