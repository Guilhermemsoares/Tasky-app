//
//  TasksTableViewHeader.swift
//  Tasky
//
//  Created by Guilherme Moreira Soares on 18/06/26.
//

import UIKit

protocol TaskTableViewHeaderDelegate: AnyObject {
   func didTapAddTaskButton()
}

class TasksTableViewHeader: UIView {
    
    weak var delegate: TaskTableViewHeaderDelegate?

    private lazy var titleLabel: UILabel = {
        let title = UILabel()
        title.translatesAutoresizingMaskIntoConstraints = false
        title.text = "Tarefas"
        title.font = .systemFont(ofSize: 20.0, weight: .bold)
        title.textColor = UIColor(named: AssetsConstants.darkPurple)
        title.textAlignment = .center
        
        return title
    }()

    private lazy var addTaskButton: UIButton = {
        let button = UIButton()
        button.translatesAutoresizingMaskIntoConstraints = false
        let plusImage = UIImage(systemName: "plus")
        button.setImage(plusImage, for: .normal)
        button.addTarget(self, action: #selector(didTapAddTaskButton), for: .touchUpInside)
        return button
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        addSubviews()
        setupConstraints()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func addSubviews() {
        addSubview(titleLabel)
        addSubview(addTaskButton)
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            titleLabel.centerXAnchor.constraint(equalTo: centerXAnchor),
            titleLabel.centerYAnchor.constraint(equalTo: centerYAnchor),
            
            addTaskButton.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -20.0),
            addTaskButton.centerYAnchor.constraint(equalTo: centerYAnchor)
        ])
    }
    
    @objc func didTapAddTaskButton() {
        delegate?.didTapAddTaskButton()
    }
}
