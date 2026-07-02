//
//  TaskRepository.swift
//  Tasky
//
//  Created by Guilherme Moreira Soares on 25/06/26.
//

import Foundation

class TaskRepository {
    
    var tasks: [Task] = []
    private let persistence: Persistence
    private let key = "tasky-tasks-key"
    
    init(persistence: Persistence = UserDefaultsPersistence()) {
        self.persistence = persistence
        loadData()
    }
    
    private func saveData() {
        do {
            let taskData = try JSONEncoder().encode(tasks)
            persistence.saveData(data: taskData, key: key)
        } catch {
            print("Error saving data \(error)")
        }
    }
    
    private func loadData() {
        guard let taskData = persistence.loadData(key: key) else {
            return
        }
        do {
            tasks = try JSONDecoder().decode([Task].self, from: taskData)
        } catch {
            print("Error loading data \(error)")
        }
    }
    
    func addTask(newTask: Task) {
        tasks.append(newTask)
        saveData()
    }
    
    func removeTask(at index: Int) {
        guard index >= 0, index < tasks.count else {
            return
        }
        tasks.remove(at: index)
        saveData()
    }
    
    func completeTask(at index: Int) {
        guard index >= 0, index < tasks.count else {
            return
        }
        tasks[index].isCompleted.toggle()
        saveData()
    }
}
