//
//  Banner.swift
//  DodoPizzaProject
//
//  Created by Владимир Погосян on 31.03.2025.
//

import UIKit
import Foundation

class BannerProdutsCell: UICollectionViewCell {
    static let identifier: String = "BannerProsuctsCell"
    
    
    private var imageView: UIImageView = {
        var imageView = UIImageView()
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = false
        imageView.clipsToBounds = true
        imageView.layer.cornerRadius = 22
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupViews()
        setupConstraints()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

extension BannerProdutsCell {
    func update(_ model: Banner) {
        imageView.image = UIImage(named: model.image)
    }
    
    func setupViews(){
        contentView.addSubview(imageView)
    }
    
    func setupConstraints(){
        
        NSLayoutConstraint.activate([
            imageView.topAnchor.constraint(equalTo: contentView.topAnchor),
            imageView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),
            imageView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            imageView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            imageView.widthAnchor.constraint(equalToConstant: 100),
            imageView.heightAnchor.constraint(equalToConstant: 120),
        ])
        
    }
}
