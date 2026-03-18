
import Foundation
import SwiftData
import SwiftUI

@Model
class MyProject {
    var name: String
    var difficulty: Difficulty
    var status: WorkStatus
    var image: Data?
    var category: String
    var id: Int
    var colorsSum: Int
    var technology: String
    
    init(name: String = "", difficulty: Difficulty = Difficulty(workDifficulty: .none), status: WorkStatus = WorkStatus(workStatus: .isDone), image: Data? = nil, category: String = "", id: Int = Int.random(in: 100000...999999), colorsSum: Int = 0, technology: String = "") {
        self.name = name
        self.difficulty = difficulty
        self.status = status
        self.image = image
        self.category = category
        self.id = id
        self.colorsSum = colorsSum
        self.technology = technology
    }
}

@Model
class Difficulty {
    var workDifficulty: WorkDifficultyType
    
    init(workDifficulty: WorkDifficultyType) {
        self.workDifficulty = workDifficulty
    }
}

enum WorkDifficultyType: String, CaseIterable, Codable {
    case none = "Нет"
    case easy = "Легко"
    case medium = "Средне"
    case difficult = "Сложно"
    
    var color: Color {
        switch self {
        case .none: return .gray
        case .easy: return .green
        case .medium: return .yellow
        case .difficult: return .red
        }
    }
}

@Model
class WorkStatus {
    var workStatus: WorkStatusType
    
    init(workStatus: WorkStatusType) {
        self.workStatus = workStatus
    }
}

enum WorkStatusType: String, CaseIterable, Codable {
    case isDone = "Готово"
    case isNotDone = "В процессе"
    
    var color: Color {
        switch self {
        case .isDone: return .green
        case .isNotDone: return .gray
        }
    }
}
