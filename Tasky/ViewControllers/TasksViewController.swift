//
//  TasksViewController.swift
//  Tasky
//
//  Created by Giovanna Moeller on 28/05/24.
//

import UIKit

protocol TaskDelegate: AnyObject {
    func didAddTask(newTask: Task)
}

class TasksViewController: UIViewController {
    
    private var taskRepository: TaskRepository
    
    init(taskRepository: TaskRepository = TaskRepository()) {
        self.taskRepository = taskRepository
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private lazy var taskIllustrationImageView: UIImageView = {
        let imageView = UIImageView(image: UIImage(named: AssetsConstants.tasksIllustration))
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.contentMode = .scaleAspectFill
        imageView.layer.cornerRadius = 24.0
        imageView.clipsToBounds = true
        return imageView
    }()
    
    private lazy var tasksTableView: UITableView = {
        let tableView = UITableView()
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.backgroundColor = .white
        tableView.delegate = self
        tableView.dataSource = self
        let header = TasksTableViewHeader(frame: .init(x: 0, y: 0, width: UIScreen.main.bounds.width, height: 64.0))
        header.delegate = self
        tableView.tableHeaderView = header
        return tableView
    }()
    
    private lazy var emptyStateLabel: UILabel = {
        let emptyLabel = UILabel()
        emptyLabel.text = "Vamos começar o dia?"
        emptyLabel.font = UIFont.boldSystemFont(ofSize: 20.0)
        emptyLabel.textColor = UIColor(named: AssetsConstants.darkPurple)
        emptyLabel.textAlignment = .center
        emptyLabel.numberOfLines = 0
        
        return emptyLabel
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupNavigationBar()
        addGradientBackground()
        addSubviews()
        setupConstraints()
        updateEmptyState()
    }
    
    private func setupNavigationBar() {
        navigationItem.hidesBackButton = true
    }
    
    private func addSubviews() {
        view.addSubview(tasksTableView)
        view.addSubview(taskIllustrationImageView)
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            taskIllustrationImageView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            taskIllustrationImageView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            
            tasksTableView.topAnchor.constraint(equalTo: taskIllustrationImageView.bottomAnchor),
            tasksTableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tasksTableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tasksTableView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
    
    private func updateEmptyState() {
        tasksTableView.backgroundView = taskRepository.tasks.isEmpty ? emptyStateLabel : nil
    }

}

extension TasksViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return taskRepository.tasks.count
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 64.0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = UITableViewCell()
        var content = cell.defaultContentConfiguration()
        let task = taskRepository.tasks[indexPath.row]
        content.text = task.title
        let description = task.description ?? ""
        content.secondaryText = description.isEmpty ? "Prioridade: \(task.priority.title)" : "\(description) • Prioridade: \(task.priority.title)"
        cell.contentConfiguration = content
        cell.accessoryView = createTaskCheckmarkButton(task: taskRepository.tasks[indexPath.row])
        return cell
    }
    
    private func createTaskCheckmarkButton(task: Task) -> UIButton {
        let completeButton = UIButton()
        completeButton.addTarget(self, action: #selector(didTapCompletedTaskButton), for: .touchUpInside)
        let symbolName = task.isCompleted ? "checkmark.circle.fill" : "checkmark.circle"
        let configuration = UIImage.SymbolConfiguration(pointSize: 24.0)
        let image = UIImage(systemName: symbolName, withConfiguration: configuration)
        completeButton.setImage(image, for: .normal)
        completeButton.frame = .init(x: 0, y: 0, width: 24, height: 24)
        return completeButton
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
    }
    
    func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        if editingStyle == .delete {
            taskRepository.removeTask(at: indexPath.row)
            tasksTableView.reloadData()
            updateEmptyState()
        }
    }
    
    @objc func didTapCompletedTaskButton(_ sender: UIButton) {
        guard let cell = sender.superview as? UITableViewCell else {
            return
        }
        
        guard let indexPath = tasksTableView.indexPath(for: cell) else {
            return
        }
        
        taskRepository.completeTask(at: indexPath.row)
        tasksTableView.reloadRows(at: [indexPath], with: .automatic)
        updateEmptyState()
    }
    
}

extension TasksViewController: TaskTableViewHeaderDelegate {
    func didTapAddTaskButton() {
        let addTaskViewController = AddTaskViewController()
        navigationController?.present(addTaskViewController, animated: true)
        addTaskViewController.delegate = self
    }
}

extension TasksViewController: TaskDelegate {
    
    func didAddTask(newTask: Task) {
        taskRepository.addTask(newTask: newTask)
        tasksTableView.reloadData()
        updateEmptyState()
    }
}
