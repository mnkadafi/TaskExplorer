//
//  TaskDetailView.swift
//  TaskExplorer
//
//  Created by Mochamad Nurkhayal Kadafi on 20/05/26.
//

import SwiftUI

struct TaskDetailView: View {
    @Environment(\.dismiss)
    private var dismiss
    
    let task: TaskModel
    let onToggle: () -> Void
    
    var body: some View {
        
        VStack {
            NavigationHeaderView(
                title: "Task Detail",
                onBackTap: {
                    dismiss()
                }
            )
            
            VStack(spacing: 24) {
                Image(systemName: task.completed ? "checkmark.circle.fill" : "circle")
                    .resizable()
                    .frame(width: 80, height: 80)
                    .foregroundStyle(task.completed ? .green : .gray)
                
                Text(task.title)
                    .font(.title2)
                    .multilineTextAlignment(.center)
                
                Button {
                    onToggle()
                } label: {
                    Text(task.completed ? "Mark as Incomplete" : "Mark as Complete")
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(task.completed ? .orange : .blue)
                        .clipShape(
                            RoundedRectangle(
                                cornerRadius: 12,
                                style: .continuous
                            )
                        )
                }
                
                Spacer()
            }
            .padding()
        }
        .background(Color(.systemGroupedBackground))
        .toolbar(.hidden, for: .navigationBar)
    }
}
