//
//  TaskListViewModelTests.swift
//  TaskExplorer
//
//  Created by Mochamad Nurkhayal Kadafi on 21/05/26.
//

import XCTest
@testable import TaskExplorer

@MainActor
final class TaskListViewModelTests: XCTestCase {

    // MARK: - Fetch Success

    func testFetchTasksSuccess() async {

        // Given
        let tasks = [
            TaskModel(
                id: 1,
                title: "Task 1",
                completed: false
            ),
            TaskModel(
                id: 2,
                title: "Task 2",
                completed: true
            )
        ]

        let (
            viewModel,
            mockService,
            _
        ) = makeSUT()

        mockService.tasksToReturn = tasks

        // When
        await viewModel.fetchTasks()

        // Then
        XCTAssertEqual(
            viewModel.displayedTasks.count,
            2
        )

        XCTAssertEqual(
            viewModel.displayedTasks.first?.title,
            "Task 1"
        )

        XCTAssertEqual(
            viewModel.viewState,
            .loaded
        )
    }

    // MARK: - Fetch Failure

    func testFetchTasksFailure() async {

        // Given
        let (
            viewModel,
            mockService,
            _
        ) = makeSUT()

        mockService.errorToThrow =
            NetworkError.invalidResponse

        // When
        await viewModel.fetchTasks()

        // Then
        switch viewModel.viewState {

        case .error(let message):
            XCTAssertFalse(message.isEmpty)

        default:
            XCTFail(
                "Expected error state"
            )
        }
    }

    // MARK: - Update Task

    func testUpdateTaskToggleCompleted() async {

        // Given
        let task = TaskModel(
            id: 1,
            title: "Task 1",
            completed: false
        )

        let (
            viewModel,
            mockService,
            mockStorage
        ) = makeSUT()

        mockService.tasksToReturn = [task]

        await viewModel.fetchTasks()

        // When
        viewModel.updateTask(task: task)

        // Then
        XCTAssertTrue(
            viewModel.displayedTasks[0].completed
        )

        XCTAssertEqual(
            mockStorage.savedStatuses[1],
            true
        )
    }

    // MARK: - Pagination

    func testLoadNextPageAppendsMoreTasks() async {

        // Given
        let tasks = (1...20).map {
            TaskModel(
                id: $0,
                title: "Task \($0)",
                completed: false
            )
        }

        let (
            viewModel,
            mockService,
            _
        ) = makeSUT()

        mockService.tasksToReturn = tasks

        await viewModel.fetchTasks()

        XCTAssertEqual(
            viewModel.displayedTasks.count,
            10
        )

        // When
        viewModel.loadNextPage()

        let expectation =
            XCTestExpectation(
                description: "Pagination loaded"
            )

        DispatchQueue.main.asyncAfter(
            deadline: .now() + 2
        ) {
            expectation.fulfill()
        }

        await fulfillment(of: [expectation])

        // Then
        XCTAssertEqual(
            viewModel.displayedTasks.count,
            20
        )
    }

    // MARK: - Saved Completion

    func testFetchTasksUsesSavedCompletionStatus() async {

        // Given
        let task = TaskModel(
            id: 1,
            title: "Task 1",
            completed: false
        )

        let (
            viewModel,
            mockService,
            mockStorage
        ) = makeSUT()

        mockStorage.savedStatuses = [
            1: true
        ]

        mockService.tasksToReturn = [task]

        // When
        await viewModel.fetchTasks()

        // Then
        XCTAssertTrue(
            viewModel.displayedTasks[0].completed
        )
    }
}

private extension TaskListViewModelTests {

    func makeSUT(
        file: StaticString = #filePath,
        line: UInt = #line
    ) -> (
        viewModel: TaskListViewModel,
        mockService: MockTaskService,
        mockStorage: MockTaskCompletionStorage
    ) {

        let mockService = MockTaskService()

        let mockStorage =
            MockTaskCompletionStorage()

        let viewModel = TaskListViewModel(
            service: mockService,
            storage: mockStorage
        )

        trackMemoryLeak(
            mockService,
            file: file,
            line: line
        )

        trackMemoryLeak(
            mockStorage,
            file: file,
            line: line
        )

        trackMemoryLeak(
            viewModel,
            file: file,
            line: line
        )

        return (
            viewModel,
            mockService,
            mockStorage
        )
    }
}

private extension XCTestCase {

    func trackMemoryLeak(
        _ instance: AnyObject,
        file: StaticString = #filePath,
        line: UInt = #line
    ) {

        addTeardownBlock { [weak instance] in

            XCTAssertNil(
                instance,
                "Potential memory leak.",
                file: file,
                line: line
            )
        }
    }
}
