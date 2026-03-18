
import SwiftUI
import SwiftData

struct ProjectView: View {
    @Bindable var project: MyProject
    var onDelete: () -> Void
    
    var body: some View {
        HStack(spacing: 0) {
            Rectangle()
                .fill(project.difficulty.workDifficulty.color)
                .frame(width: 6, height: 70)
                .cornerRadius(3)
            
            HStack(spacing: 12) {
                if let imageData = project.image, let uiImage = UIImage(data: imageData) {
                    Image(uiImage: uiImage)
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                        .frame(width: 60, height: 60)
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                } else {
                    Image(systemName: "photo")
                        .frame(width: 60, height: 60)
                        .background(Color.gray.opacity(0.1))
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                }
                

                VStack(alignment: .leading, spacing: 4) {
                    HStack {
                        Text(project.name)
                            .font(.headline)
                            .bold()
                            .lineLimit(1)
                        
                        Spacer()
                        
                        Image(systemName: "checkmark.seal.fill")
                            .font(.system(size: 20))
                            .foregroundStyle(project.status.workStatus.color)
                    }
                    
                    HStack(spacing: 12) {
                        Text(project.category)
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                        
                        Text("\(project.colorsSum) цветов")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                        
                        Text(project.technology)
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                }
            }
            .padding(.vertical, 8)
            .padding(.horizontal, 12)
        }
        .background(Color(.systemBackground))
        .cornerRadius(8)
        .shadow(color: Color.black.opacity(0.1), radius: 3, x: 0, y: 2)
        .padding(.horizontal, 8)
        .padding(.vertical, 4)
    }
}


#Preview {
    let config = ModelConfiguration(isStoredInMemoryOnly: true)
    let container = try! ModelContainer(for: MyProject.self, configurations: config)

    let testProject = MyProject(
        name: "Вязаный шарф с узором",
        difficulty: Difficulty(workDifficulty: .medium),
        status: WorkStatus(workStatus: .isNotDone),
        category: "Шарф",
        colorsSum: 3,
        technology: "Спицы"
    )
    
    return ProjectView(project: testProject, onDelete: {})
        .modelContainer(container)
        .padding()
}
