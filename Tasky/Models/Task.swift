//
//  Task.swift
//  Tasky
//
//  Created by Guilherme Moreira Soares on 15/06/26.
//

enum Priority: Int, CaseIterable, Codable {
    case low
    case medium
    case high
    
    var title: String {
        switch self {
        case .low: return "Baixa"
        case .medium: return "Média"
        case .high: return "Alta"
        }
    }
}

struct Task: Codable {
    
    var title: String
    var description: String?
    var isCompleted: Bool = false
    var priority: Priority = .medium
}

//var tasks: [Task] = [Task(title: "Fazer café", priority: .low), Task(title: "Estudar Swift", description: "MVC", priority: .high), Task(title: "Fazer trabalho da faculdade", priority: .medium)]
