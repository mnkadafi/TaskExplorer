//
//  TaskCompletionStorage.swift
//  TaskExplorer
//
//  Created by Mochamad Nurkhayal Kadafi on 21/05/26.
//

import Foundation

protocol TaskCompletionStorageProtocol {
    func saveCompletionStatus(taskId: Int, completed: Bool)
    func loadCompletionStatuses() -> [Int: Bool]
}

final class TaskCompletionStorage: TaskCompletionStorageProtocol {

    private let key = "task_completion_status"

    func saveCompletionStatus(taskId: Int, completed: Bool) {
        var currentData = loadCompletionStatuses()

        currentData[taskId] = completed

        let stringKeyedData = currentData.reduce(
            into: [String: Bool]()
        ) {
            $0[String($1.key)] = $1.value
        }

        UserDefaults.standard.set(
            stringKeyedData,
            forKey: key
        )
    }

    func loadCompletionStatuses() -> [Int: Bool] {
        guard let savedData = UserDefaults.standard.dictionary(forKey: key) as? [String: Bool] else {
            return [:]
        }

        return savedData.reduce(into: [Int: Bool]()) {
            if let intKey = Int($1.key) {
                $0[intKey] = $1.value
            }
        }
    }
}
