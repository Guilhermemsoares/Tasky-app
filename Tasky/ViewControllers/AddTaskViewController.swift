//
//  AddTaskViewController.swift
//  Tasky
//
//  Created by Guilherme Moreira Soares on 19/06/26.
//

import UIKit

class AddTaskViewController: UIViewController {
    
    weak var delegate: TaskDelegate?
    
    private lazy var addNewTaskLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "Adicionar tarefa"
        label.font = UIFont.boldSystemFont(ofSize: 20.0)
        label.textColor = UIColor(named: AssetsConstants.darkPurple)
        label.textAlignment = .center
        
        return label
    }()
    
    private lazy var titleLabel: UILabel = {
        let title = UILabel()
        title.translatesAutoresizingMaskIntoConstraints = false
        title.text = "Título"
        title.font = UIFont.boldSystemFont(ofSize: 16.0)
        title.textColor = UIColor(named: AssetsConstants.darkPurple)
        title.textAlignment = .center
        
        return title
    }()
    
    private lazy var titleTextField: UITextField = {
        let textField = UITextField()
        textField.translatesAutoresizingMaskIntoConstraints = false
        textField.placeholder = "Título da tarefa"
        textField.borderStyle = .roundedRect
        
        return textField
    }()
    
    private lazy var descriptionLabel: UILabel = {
        let description = UILabel()
        description.translatesAutoresizingMaskIntoConstraints = false
        description.text = "Descrição"
        description.font = UIFont.boldSystemFont(ofSize: 16.0)
        description.textColor = UIColor(named: AssetsConstants.darkPurple)
        description.textAlignment = .center
        return description
    }()
    
    private lazy var descriptionTextField: UITextField = {
        let descriptionTextField = UITextField()
        descriptionTextField.translatesAutoresizingMaskIntoConstraints = false
        descriptionTextField.placeholder = "Descrição da tarefa"
        descriptionTextField.borderStyle = .roundedRect
        
        return descriptionTextField
    }()
    
    private lazy var priorityLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "Prioridade"
        label.font = UIFont.boldSystemFont(ofSize: 16.0)
        label.textColor = UIColor(named: AssetsConstants.darkPurple)
        label.textAlignment = .center
        return label
    }()
    
    private lazy var prioritySegmentedControl: UISegmentedControl = {
        let titles = Priority.allCases.map { $0.title }
        let segmentedControl = UISegmentedControl(items: titles)
        segmentedControl.translatesAutoresizingMaskIntoConstraints = false
        segmentedControl.selectedSegmentIndex = Priority.medium.rawValue
        return segmentedControl
    }()
    
    private lazy var saveButton: UIButton = {
        let button = UIButton(type: .system)
             button.translatesAutoresizingMaskIntoConstraints = false
             button.setTitle("Salvar", for: .normal)
             button.addTarget(self, action: #selector(saveTask), for: .touchUpInside)
             button.titleLabel?.font = .systemFont(ofSize: 18.0, weight: .bold)
             return button
    }()
    
    private func showEmptyTitleAlert() {
        let uiAlert = UIAlertController(title: "Ops!", message: "O título da tarefa não pode estar vazio.", preferredStyle: .alert)
        let uiAlertAction = UIAlertAction(title: "OK", style: .default)
        uiAlert.addAction(uiAlertAction)
        self.present(uiAlert, animated: true)
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        addSubViews()
        setupConstraints()
    }
    
    private func addSubViews() {
        view.addSubview(addNewTaskLabel)
        view.addSubview(titleLabel)
        view.addSubview(titleTextField)
        view.addSubview(descriptionLabel)
        view.addSubview(descriptionTextField)
        view.addSubview(priorityLabel)
        view.addSubview(prioritySegmentedControl)
        view.addSubview(saveButton)
    }
    
    private func setupConstraints() {
         NSLayoutConstraint.activate([
             addNewTaskLabel.topAnchor.constraint(equalTo: view.topAnchor, constant: 32.0),
             addNewTaskLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
             
             titleLabel.topAnchor.constraint(equalTo: addNewTaskLabel.bottomAnchor, constant: 24.0),
             titleLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
             
             titleTextField.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 8),
             titleTextField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
             titleTextField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
             titleTextField.heightAnchor.constraint(equalToConstant: 44.0),
             
             descriptionLabel.topAnchor.constraint(equalTo: titleTextField.bottomAnchor, constant: 20),
             descriptionLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
             
             descriptionTextField.topAnchor.constraint(equalTo: descriptionLabel.bottomAnchor, constant: 8),
             descriptionTextField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
             descriptionTextField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
             descriptionTextField.heightAnchor.constraint(equalToConstant: 44.0),
             
             priorityLabel.topAnchor.constraint(equalTo: descriptionTextField.bottomAnchor, constant: 20),
             priorityLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
             
             prioritySegmentedControl.topAnchor.constraint(equalTo: priorityLabel.bottomAnchor, constant: 8),
             prioritySegmentedControl.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
             prioritySegmentedControl.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
             
             saveButton.topAnchor.constraint(equalTo: prioritySegmentedControl.bottomAnchor, constant: 20),
             saveButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
         ])
     }
     
     @objc private func saveTask() {
         guard let title = titleTextField.text, !title.isEmpty
         else {
             showEmptyTitleAlert()
             return
         }
         
         let priority = Priority(rawValue: prioritySegmentedControl.selectedSegmentIndex) ?? .medium
         let newTask = Task(title: title, description: descriptionTextField.text, priority: priority)
         dismiss(animated: true)
         delegate?.didAddTask(newTask: newTask)
     }
}
