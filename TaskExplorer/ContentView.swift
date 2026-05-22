//
//  ContentView.swift
//  TaskExplorer
//
//  Created by Mochamad Nurkhayal Kadafi on 20/05/26.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = TaskListViewModel()
    
    var body: some View {
        TaskListView(viewModel: viewModel)
    }
}
