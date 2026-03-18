
import SwiftUI
import SwiftData

struct AppView: View {
    @Environment(\.modelContext) var modelContext
    @Query(sort: \MyProject.name) var projects: [MyProject]
    @State private var searchText = ""
    @State private var selectedDifficulty: WorkDifficultyType? = nil
    @State private var selectedStatus: WorkStatusType? = nil
    @State private var showCompleted = true
    
    @State var projectsToEdit: [MyProject] = []

    func addNewProject() {
        let newProject = MyProject(
            name: "Новый проект",
            difficulty: Difficulty(workDifficulty: .none),
            status: WorkStatus(workStatus: .isNotDone),
            category: "",
            colorsSum: 0,
            technology: ""
        )
        modelContext.insert(newProject)
        projectsToEdit.append(newProject)
    }
    
    func deleteProjects(_ indexSet: IndexSet) {
        for index in indexSet {
            modelContext.delete(projects[index])
        }
        try? modelContext.save()
    }
    
    var filteredProjects: [MyProject] {
        var result = projects
        
        if !searchText.isEmpty {
            result = result.filter {
                $0.name.localizedCaseInsensitiveContains(searchText) ||
                $0.technology.localizedCaseInsensitiveContains(searchText) ||
                $0.category.localizedCaseInsensitiveContains(searchText)
            }
        }
        
        if let difficulty = selectedDifficulty {
            result = result.filter { $0.difficulty.workDifficulty == difficulty }
        }
        
        if let status = selectedStatus {
            result = result.filter { $0.status.workStatus == status }
        }
        
        if !showCompleted {
            result = result.filter { $0.status.workStatus != .isDone }
        }
        
        return result
    }

    var body: some View {
        NavigationStack(path: $projectsToEdit) {
            VStack {
                TextField("Поиск по названию, технике или категории", text: $searchText)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .padding(.horizontal)
                
                HStack {
                    Picker("Сложность", selection: $selectedDifficulty) {
                        Text("Все").tag(nil as WorkDifficultyType?)
                        ForEach(WorkDifficultyType.allCases, id: \.self) { difficulty in
                            Text(difficulty.rawValue).tag(difficulty as WorkDifficultyType?)
                        }
                    }
                    .pickerStyle(MenuPickerStyle())
                    
                    Picker("Статус", selection: $selectedStatus) {
                        Text("Все").tag(nil as WorkStatusType?)
                        ForEach(WorkStatusType.allCases, id: \.self) { status in
                            Text(status.rawValue).tag(status as WorkStatusType?)
                        }
                    }
                    .pickerStyle(MenuPickerStyle())
                }
                .padding(.horizontal)
                

                List {
                    ForEach(filteredProjects) { project in
                        ZStack {
                            NavigationLink(value: project) {
                                EmptyView()
                            }
                            .opacity(0)
                            
                            ProjectView(project: project) {
                                modelContext.delete(project)
                                try? modelContext.save()
                            }
                        }
                    }
                    .onDelete(perform: deleteProjects)
                }
                .listStyle(.plain)
                .navigationDestination(for: MyProject.self) { project in
                    EditNewProject(project: project)
                }
            }
            .navigationTitle("Мои проекты")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: addNewProject) {
                        Image(systemName: "plus")
                            .foregroundColor(.green)
                    }
                }
            }
        }
    }
}

#Preview {
    AppView()
        .modelContainer(for: [MyProject.self, Difficulty.self, WorkStatus.self])
}
