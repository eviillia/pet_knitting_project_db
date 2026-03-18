
import Foundation
import SwiftData

@Model
final class MyNote {
    var title: String
    var body: String
    var timeCreated: Date
    var isDone: Bool
    var category: Category
    
    init(title: String = "", body: String = "", timeCreated: Date = Date(), isDone: Bool = false, category: Category = Category(name: "none", priority: .none))
    {
        self.title = title
        self.body = body
        self.timeCreated = timeCreated
        self.isDone = isDone
        self.category = category
    }
}

@Model
final class Category {
    var name: String
    var priority: PriorityType
    
    init(name: String, priority: PriorityType) {
        self.name = name
        self.priority = priority
    }
}

enum PriorityType: String, CaseIterable, Codable {
    case none = "Нет"
    case low = "Низкий"
    case medium = "Средний"
    case high = "Высокий"
    
    var color: String {
        switch self {
        case .none: return "gray"
        case .low: return "green"
        case .medium: return "yellow"
        case .high: return "red"
        }
    }
}
