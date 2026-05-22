# Task Explorer

A simple SwiftUI application that displays task data from a remote API with pagination, local completion persistence, and detail navigation.

---

# Features

- Fetch task list from API
- Pagination / infinite scrolling
- Toggle task completion
- Persist completion state locally
- Task detail screen
- Loading & error states
- Unit testing with mocks

---

# Tech Stack

- SwiftUI
- MVVM Architecture
- URLSession
- Async/Await
- UserDefaults
- XCTest

---

# Setup Instructions

## Requirements

- Xcode 16+
- iOS 18+
- Swift 6

## Run Project
1. Clone repository
git clone "https://github.com/mnkadafi/TaskExplorer"

2. Open
TaskExplorer.xcodeproj

3. Run project using:
iPhone Simulator or Physical Device

## Architecture Explanation
The project uses the MVVM (Model-View-ViewModel) architecture pattern.

### Layers
### View
Responsible for rendering UI and forwarding user actions to the ViewModel.

### ViewModel
### Handles:
- business logic
- pagination
- loading state
- task updates
- local persistence integration

### Service Layer
Responsible for network communication using URLSession and async/await.

### Storage Layer
Responsible for persisting task completion states locally using UserDefaults.

### Networking
Networking is implemented using:
- URLSession
- async/await
- protocol-based abstraction for testability

Example:
- APIClientProtocol
- TaskServiceProtocol
- Pagination

Pagination is implemented locally by:
- storing all fetched tasks
- rendering tasks incrementally in batches of 10 items

Additional tasks are loaded automatically when the user scrolls to the bottom.

### Persistence
Task completion status is stored locally using UserDefaults.
This allows completion states to persist after app relaunch.

### Testing
Unit tests were added for:
- successful task fetch
- failure handling
- pagination
- task completion toggle
- local persistence integration

Mocks were used to isolate dependencies.

## Trade-offs / Assumptions
### Trade-offs
- UserDefaults was used instead of CoreData for simplicity and faster implementation.
- Pagination is simulated locally because the provided API does not support server-side pagination.
- Skeleton loading UI was not implemented to keep the solution lightweight and focused.

### Assumptions
- API response structure remains stable.
- Task IDs are unique.
- Local persistence only stores completion status.

## AI Usage Report
### AI Tools Used
- ChatGPT

### Tasks Assisted by AI
AI was used to assist with:
- architecture discussion
- networking layer discussion
- pagination approach discussion
- unit testing structure
- Swift concurrency best practices
- Decisions Made Manually

The following decisions were made manually:
- overall MVVM structure
- networking layer refinement
- UI/UX implementation
- pagination behavior
- local persistence strategy
- project organization
- naming conventions
- Limitations / Corrections Applied

AI-generated suggestions were reviewed and adjusted manually when needed.
Examples:
- simplifying overly abstract networking structures
- adapting architecture scope to fit the take-home requirements
- fixing concurrency and pagination issues
- refining UI layout behavior
