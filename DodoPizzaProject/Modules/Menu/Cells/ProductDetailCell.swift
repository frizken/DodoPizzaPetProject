//
//  ProductDetail.swift
//  DodoPizzaProject
//
//  Created by Владимир Погосян on 18.03.2025.
//
import UIKit

class ProductDetailCell: UICollectionViewCell {
    let cellWidth = UIScreen.main.bounds.width / 3 - (20 * 4) / 3
    static let reuseId = "PhotoCollectionCell"
    
    private let containerView = View(type: .contentView)
    
    var ImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.heightAnchor.constraint(equalToConstant: 100).isActive = true
        imageView.widthAnchor.constraint(equalToConstant: 100).isActive = true
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.backgroundColor = .blue
        imageView.image = UIImage.init(named: "Cucumber")
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        imageView.clipsToBounds = true
        
        return imageView
    }()
    
    
    private let nameLabel = Label(type: .name)
    private let priceLabel = Label(type: .price)
    
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupViews()
        setupConstraints()
    }
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
}

extension ProductDetailCell {
    func setupViews() {
        contentView.addSubview(containerView)
        containerView.addSubview(ImageView)
        containerView.addSubview(nameLabel)
        containerView.addSubview(priceLabel)
    }
    
    func setupConstraints() {
        NSLayoutConstraint.activate([
            containerView.topAnchor.constraint(equalTo: contentView.topAnchor),
            containerView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),
            containerView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            containerView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            containerView.widthAnchor.constraint(equalToConstant: cellWidth)
        ])
        
        NSLayoutConstraint.activate([
            ImageView.topAnchor.constraint(equalTo: containerView.topAnchor, constant: 5),
            ImageView.centerXAnchor.constraint(equalTo: containerView.centerXAnchor)
        ])
        
        NSLayoutConstraint.activate([
            nameLabel.topAnchor.constraint(equalTo: ImageView.bottomAnchor, constant: 5),
            nameLabel.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 5),
            nameLabel.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -5)
        ])
        
        NSLayoutConstraint.activate([
            priceLabel.topAnchor.constraint(equalTo: nameLabel.bottomAnchor, constant: 10),
            priceLabel.centerXAnchor.constraint(equalTo: containerView.centerXAnchor),
            priceLabel.bottomAnchor.constraint(equalTo: containerView.bottomAnchor, constant: -5)
        ])
        
    }
}
