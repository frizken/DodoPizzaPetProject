//
//  UIVIew.swift
//  DodoPizzaProject
//
//  Created by Владимир Погосян on 12.05.2025.
//

import UIKit


enum ViewType {
    case backView
    case contentView
    case categories
    case products
}

final class View: UIView {
    init(type: ViewType) {
        super.init(frame: .zero)
        
        setup(type: type)
    }
    
    
    func setup(type: ViewType) {
        switch type {
        case .backView:
            backgroundColor = .systemGray6
            translatesAutoresizingMaskIntoConstraints = false
        case .contentView:
            backgroundColor = .white
            translatesAutoresizingMaskIntoConstraints = false
        case .categories:
            backgroundColor = .systemGray6
            applyShadow(cornerRadius: 5)
            translatesAutoresizingMaskIntoConstraints = false
        case .products:
            backgroundColor = .white
            translatesAutoresizingMaskIntoConstraints = false
            applyShadow(cornerRadius: 10)
        }
    }
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
}
