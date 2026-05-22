//
//  TaskListViewModel.swift
//  TaskExplorer
//
//  Created by Mochamad Nurkhayal Kadafi on 20/05/26.
//

import Foundation
import SwiftUI

@MainActor
final class TaskListViewModel: ObservableObject {
    
    enum ViewState: Equatable {
        case loading
        case loaded
        case error(String)
    }
    
    @Published var displayedTasks: [TaskModel] = []
    @Published var viewState: ViewState = .loading
    @Published var isLoadingMore = false
    
    private var allTasks: [TaskModel] = []
    private let pageSize = 10
    private var currentPage = 0
    
    // Dependency
    private let service: TaskServiceProtocol
    private let storage: TaskCompletionStorageProtocol

    init(
        service: TaskServiceProtocol = TaskService(),
        storage: TaskCompletionStorageProtocol = TaskCompletionStorage()
    ) {
        self.service = service
        self.storage = storage
    }
    
    func fetchTasks() async {
        viewState = .loading
        
        displayedTasks = []
        allTasks = []
        currentPage = 0
        
        do {
            let tasks = try await service.fetchTasks()
            let savedStatuses = storage.loadCompletionStatuses()

            allTasks = mergeCompletionStatuses(tasks: tasks)
            currentPage = 1
            
            displayedTasks = Array(
                allTasks.prefix(pageSize)
            )
            
            viewState = .loaded
            
        } catch {
            viewState = .error(error.localizedDescription)
        }
    }
    
    func loadNextPage() {
        guard !isLoadingMore else { return }
        guard displayedTasks.count < allTasks.count else { return }

        isLoadingMore = true
        
        Task {
            defer {
                isLoadingMore = false
            }
            
            try? await Task.sleep(
                for: .seconds(1.5)
            )

            let startIndex = currentPage * pageSize
            let endIndex = min(startIndex + pageSize, allTasks.count)

            let nextTasks = Array(allTasks[startIndex..<endIndex])

            displayedTasks.append(contentsOf: nextTasks)
            currentPage += 1
        }
    }
    
    func mergeCompletionStatuses(tasks: [TaskModel]) -> [TaskModel] {

        let savedStatuses = storage.loadCompletionStatuses()

        return tasks.map { task in
            var updatedTask = task

            if let savedStatus =
                savedStatuses[task.id] {

                updatedTask.completed =
                    savedStatus
            }

            return updatedTask
        }
    }
    
    func updateTask(task: TaskModel) {
        guard let allIndex = allTasks.firstIndex(where: { $0.id == task.id }) else {
            return
        }

        allTasks[allIndex].completed.toggle()

        if let displayedIndex = displayedTasks.firstIndex(where: { $0.id == task.id }) {
            displayedTasks[displayedIndex] = allTasks[allIndex]
        }

        storage.saveCompletionStatus(
            taskId: task.id,
            completed: allTasks[allIndex].completed
        )
    }
}
