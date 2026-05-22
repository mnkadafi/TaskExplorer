//
//  TaskListView.swift
//  TaskExplorer
//
//  Created by Mochamad Nurkhayal Kadafi on 20/05/26.
//

import Foundation
import SwiftUI

struct TaskListView: View {
    @ObservedObject var viewModel: TaskListViewModel
    
    init(viewModel: TaskListViewModel) {
        self.viewModel = viewModel
    }
    
    var body: some View {
        NavigationStack {
            contentView()
        }
        .toolbar(.hidden, for: .navigationBar)
        .task {
            await viewModel.fetchTasks()
        }
    }
    
    private func contentView() -> some View {
        VStack(alignment: .leading) {
            NavigationHeaderView(
                title: "Task List",
                onBackTap: nil
            )
            
            switch viewModel.viewState {
            case .loading:
                ZStack {
                    Color.black
                        .opacity(0.1)
                        .edgesIgnoringSafeArea(.all)
                    
                    VStack(spacing: 16) {
                        ProgressView()
                            .progressViewStyle(CircularProgressViewStyle(tint: .gray))
                            .scaleEffect(2)
                    }
                    .padding(36)
                    .background(
                        RoundedRectangle(cornerRadius: 5)
                            .fill(Color(.systemBackground))
                    )
                }
                .transition(.opacity)
                
            case .loaded:
                ScrollView {
                    LazyVStack(alignment: .leading, spacing: 12) {
                        ForEach(viewModel.displayedTasks) { task in
                            NavigationLink {
                                TaskDetailView(
                                    task: task,
                                    onToggle: {
                                        viewModel.updateTask(task: task)
                                    }
                                )
                            } label: {
                                taskRowView(task: task)
                            }
                            .onAppear {
                                if task == viewModel.displayedTasks.last {
                                    viewModel.loadNextPage()
                                }
                            }
                        }
                        
                        if viewModel.isLoadingMore {
                            HStack {
                                Spacer()

                                ProgressView()
                            
                                Spacer()
                            }
                            .padding()
                        }
                    }
                    .padding(.top, 12)
                    .padding(.horizontal, 16)
                }
                
            case .error(let message):
                errorStateView(message: message)
                
            }
        }
        .background(Color(.systemGroupedBackground))
    }
    
    private func taskRowView(task: TaskModel) -> some View {
        HStack(alignment: .top, spacing: 12) {
            
            Button {
                viewModel.updateTask(task: task)
            } label: {
                Image(systemName: task.completed ? "checkmark.circle.fill" : "circle")
                    .resizable()
                    .foregroundStyle(task.completed ? .green : .gray)
                    .frame(width: 30, height: 30)
            }
            
            VStack(alignment: .leading) {
                Text(task.title)
                    .font(.title2)
                    .foregroundStyle(.black)
                    .multilineTextAlignment(.leading)
                
                if task.completed {
                    Text("COMPLETED")
                        .font(.body)
                        .fontWeight(.medium)
                        .foregroundStyle(.green)
                        .padding(.vertical, 2)
                        .padding(.horizontal, 6)
                        .background(.green.opacity(0.2))
                        .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
                    
                    Spacer()
                }
            }
        }
        .padding(.vertical, 12)
        .padding(.horizontal, 12)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.white)
        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
        .overlay(
            RoundedRectangle(
                cornerRadius: 12,
                style: .continuous
            )
            .stroke(
                task.completed ? Color.green.opacity(0.6) : Color.clear,
                lineWidth: 2
            )
        )
        .compositingGroup()
        .shadow(
            color: .gray.opacity(0.5),
            radius: 3,
            x: 0,
            y: 2
        )
    }
    
    private func errorStateView(message: String) -> some View {
        VStack(spacing: 8) {
            Image(systemName: "exclamationmark.icloud.fill")
                .resizable()
                .foregroundStyle(.yellow)
                .scaledToFit()
                .frame(width: 120, height: 120)
            
            Text(message)
                .font(.title2)
                .foregroundStyle(.black)
                .multilineTextAlignment(.center)

            Text("Please try again")
                .font(.title3)
                .foregroundStyle(.black)
                .multilineTextAlignment(.center)
            
            Button {
                Task {
                    await viewModel.fetchTasks()
                }
            } label: {
                Text("Refresh Page")
                    .font(.title3)
                    .fontWeight(.medium)
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
            }
            .background(.blue)
            .cornerRadius(8)
            .padding(.top, 16)
            .padding(.horizontal, 16)
            .shadow(
                color: .gray,
                radius: 4,
                x: 0,
                y: 4
            )
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding(.horizontal, 24)
    }
}

struct NavigationHeaderView: View {
    let title: String
    let onBackTap: (() -> Void)?
    
    var body: some View {
        HStack {
            if let onBackTap {
                Button(action: onBackTap) {
                    Image(systemName: "arrow.left")
                        .font(Font.system(size: 18))
                        .foregroundColor(.black)
                }
            }
            
            Text(title)
                .font(.title2)
                .foregroundColor(.black)
            
            Spacer()
        }
        .padding(.horizontal, 20)
        .padding(.top, 10)
        .padding(.bottom, 15)
        .background(.white)
        .compositingGroup()
        .shadow(
            color: .gray.opacity(0.5),
            radius: 4,
            x: 0,
            y: 2
        )
    }
}

#Preview {
    ContentView()
}
