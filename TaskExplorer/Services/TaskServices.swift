//
//  TaskServices.swift
//  TaskExplorer
//
//  Created by Mochamad Nurkhayal Kadafi on 21/05/26.
//

import Foundation

protocol TaskServiceProtocol {
    func fetchTasks() async throws -> [TaskModel]
}

final class TaskService: TaskServiceProtocol {

    private let apiClient: APIClientProtocol

    init(apiClient: APIClientProtocol = APIClient()) {
        self.apiClient = apiClient
    }

    func fetchTasks() async throws -> [TaskModel] {
        let endpoint = TodosEndpoint()
        let response: [TaskResponse] = try await apiClient.request(from: endpoint)

        return response.compactMap { $0.toDomain() }
    }
}
