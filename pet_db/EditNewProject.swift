
import SwiftUI
import SwiftData
import PhotosUI

struct EditNewProject: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext
    @Bindable var project: MyProject
    
    @State private var pickerItem: PhotosPickerItem?

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            PhotosPicker(selection: $pickerItem, matching: .images) {
                            if let imageData = project.image, let uiImage = UIImage(data: imageData) {
                                Image(uiImage: uiImage)
                                    .resizable()
                                    .scaledToFit()
                                    .frame(height: 200)
                                    .cornerRadius(8)
                            } else {
                                Label("Выберите фото", systemImage: "photo")
                                    .font(.system(size: 18, weight: .medium))
                                    .frame(maxWidth: .infinity)
                                    .padding()
                                    .background(Color.gray.opacity(0.1))
                                    .cornerRadius(8)
                            }
                        }
                        .onChange(of: pickerItem) { _, newItem in
                            Task {
                                if let data = try? await newItem?.loadTransferable(type: Data.self) {
                                    project.image = data
                                }
                            }
                        }
            Text("Название:")
                .foregroundColor(.blue)
            TextField("Введите название", text: $project.name)
                .textFieldStyle(.roundedBorder)

            Text("Сложность проекта:")
                .foregroundColor(.blue)
            Picker("Сложность", selection: $project.difficulty.workDifficulty) {
                ForEach(WorkDifficultyType.allCases, id: \.self) { difficulty in
                    Text(difficulty.rawValue).tag(difficulty)
                }
            }
            .pickerStyle(.segmented)
            
            Text("Статус проекта:")
                .foregroundColor(.blue)
            Picker("Статус", selection: $project.status.workStatus) {
                ForEach(WorkStatusType.allCases, id: \.self) { status in
                Text(status.rawValue).tag(status)
                }
            }
            .pickerStyle(.segmented)

            Text("Количество цветов:")
                .foregroundColor(.blue)
            TextField("Введите количество цветов", value: $project.colorsSum, format: .number)
                .textFieldStyle(.roundedBorder)

            
            Text("Техника:")
                .foregroundColor(.blue)
            TextField("Введите название техники", text: $project.technology)
                .textFieldStyle(.roundedBorder)
            
            Spacer()

            Button("Добавить проект") {
                try? modelContext.save()
                dismiss()
            }
            .buttonStyle(.borderedProminent)
            .frame(maxWidth: .infinity)
        }
        .padding(20)
    }
}



    #Preview {
        let config = ModelConfiguration(isStoredInMemoryOnly: true)
        let container = try! ModelContainer(for: MyProject.self, configurations: config)

        let testProject = MyProject(
            name: "Мой вязаный шарф",
            difficulty: Difficulty(workDifficulty: .medium),
            status: WorkStatus(workStatus: .isNotDone),
            category: "Шарф",
            colorsSum: 3,
            technology: "Спицы"
        )
        
        return EditNewProject(project: testProject)
            .modelContainer(container)
    }
