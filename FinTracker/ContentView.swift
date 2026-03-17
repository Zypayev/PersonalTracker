import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = ContentViewModel()
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color(uiColor: .systemGroupedBackground).ignoresSafeArea()
                
                VStack(spacing: 0) {
                    
                    if viewModel.tasks.isEmpty && !viewModel.isLoading {
                        emptyStateView
                    } else {
                        taskList
                    }
                    
                    if !viewModel.tasks.isEmpty {
                        progressHeader
                    }
                }
            }
            .navigationTitle("My Tasks")
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button {
                        Task { await viewModel.addTask() }
                    } label: {
                        Image(systemName: "plus.circle.fill")
                            .symbolRenderingMode(.hierarchical)
                            .font(.title2)
                    }
                    .disabled(viewModel.isLoading)
                }
            }
            .overlay {
                if viewModel.isLoading { loadingOverlay }
            }
        }
    }
    
    // MARK: - Subviews
    
    private var progressHeader: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text("Daily Progress")
                    .font(.subheadline).bold()
                    .foregroundColor(.secondary)
                Spacer()
                Text("\(Int(viewModel.completionPercentage * 100))%")
                    .font(.caption).bold()
                    .padding(.horizontal, 8)
                    .padding(.vertical, 2)
                    .background(.blue.opacity(0.5))
                    .cornerRadius(5)
            }
            
            ProgressView(value: viewModel.completionPercentage)
                .tint(.blue)
                .scaleEffect(x: 1, y: 1.5, anchor: .center) // Makes bar slightly thicker
        }
        .padding()
        .background(Color(uiColor: .secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 12))
        .padding(.horizontal)
        .padding(.top, 10)
    }
    
    private var taskList: some View {
        List {
            ForEach($viewModel.tasks) { $task in
                HStack(spacing: 15) {
                    Toggle("", isOn: $task.done)
                        .toggleStyle(CheckmarkToggleStyle())
                    
                    Text(task.title)
                        .strikethrough(task.done)
                        .foregroundColor(task.done ? .secondary : .primary)
                    
                    Spacer()
                }
                .padding(.vertical, 4)
            }
            .onDelete(perform: viewModel.deleteTask)
        }
        .listStyle(.insetGrouped)
    }
    
    private var emptyStateView: some View {
        VStack(spacing: 15) {
            Image(systemName: "list.bullet.clipboard.fill")
                .font(.system(size: 50))
                .foregroundStyle(.tertiary)
            Text("No tasks yet")
                .font(.headline)
                .foregroundColor(.secondary)
        }
    }
    
    private var loadingOverlay: some View {
        ProgressView()
            .padding(20)
            .background(.ultraThinMaterial)
            .clipShape(RoundedRectangle(cornerRadius: 16))
    }
}

// Custom Toggle Style for that "Checkmark" look
struct CheckmarkToggleStyle: ToggleStyle {
    func makeBody(configuration: Configuration) -> some View {
        Button {
            withAnimation(.spring(response: 0.3, dampingFraction: 0.6)) {
                configuration.isOn.toggle()
            }
        } label: {
            Image(systemName: configuration.isOn ? "checkmark.circle.fill" : "circle")
                .font(.title2)
                .foregroundColor(configuration.isOn ? .blue : .gray.opacity(0.4))
        }
        .buttonStyle(.plain)
    }
}


#Preview {
    ContentView()
}

