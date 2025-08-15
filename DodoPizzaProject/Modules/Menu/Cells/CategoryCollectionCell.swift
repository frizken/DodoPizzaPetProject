//
//  CategoryCollectionCell.swift
//  DodoPizzaProject
//
//  Created by Владимир Погосян on 22.03.2025.
//
import UIKit

class CategoryCollectionCell: UICollectionViewCell {
    static let identifier = "CategoryCollectionCell"
    
    
    private let containerView = View(type: .categories)
    private let nameLabel = Label(type: .description)
    /*
    private let nameLabel: UILabel = {
        let label = UILabel()
        label.textColor = .black
        label.font = UIFont.systemFont(ofSize: 15)
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    */
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupViews()
        setupConstraints()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupViews()
        setupConstraints()
    }
}

extension CategoryCollectionCell {
    func setupViews() {
        contentView.addSubview(containerView)
        containerView.addSubview(nameLabel)
    }
    
    func setupConstraints() {
        NSLayoutConstraint.activate([
            containerView.topAnchor.constraint(equalTo: contentView.topAnchor,constant: 5),
            containerView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor,constant: -5),
            containerView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 5),
            containerView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -5),
            
        ])
        NSLayoutConstraint.activate([
            nameLabel.topAnchor.constraint(equalTo: containerView.topAnchor, constant: 2),
            nameLabel.leftAnchor.constraint(equalTo: containerView.leftAnchor, constant: 8),
            nameLabel.rightAnchor.constraint(equalTo: containerView.rightAnchor, constant: -8),
            nameLabel.bottomAnchor.constraint(equalTo: containerView.bottomAnchor, constant: -2)
        ])
    }
    
    func update(_ string: String) {
        nameLabel.text = string
    }
}
