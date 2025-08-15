//
//  Label.swift
//  DodoPizzaProject
//
//  Created by Владимир Погосян on 12.05.2025.
//

import UIKit

enum LabelType {
    case name
    case description
    case price
    case banner
    case cartPrice
}

class Label: UILabel {
    
    init(type: LabelType, text: String = "") {
        super.init(frame: .zero)
        
        commonInit(type, text)
    }
    
    func commonInit(_ type: LabelType, _ text: String = "") {
        
        switch type {
            
        case .name:
            self.text = text
            textColor = .black
            numberOfLines = 0
            adjustsFontSizeToFitWidth = true
            font = UIFont.systemFont(ofSize: 15)
            translatesAutoresizingMaskIntoConstraints = false
            numberOfLines = 2
        case .description:
            self.text = text
            textColor = .black
            clipsToBounds = true
            numberOfLines = 2
            translatesAutoresizingMaskIntoConstraints = false
            font = UIFont.systemFont(ofSize: 15)
            
        case .price:
            self.text = text
            layer.cornerRadius = 20
            adjustsFontSizeToFitWidth = true
            textColor = .orange
            translatesAutoresizingMaskIntoConstraints = false
            
        case .banner:
            self.text = text
            font = UIFont.boldSystemFont(ofSize: 22)
            self.lineBreakMode = .byWordWrapping
            translatesAutoresizingMaskIntoConstraints = false
        case .cartPrice:
            self.text = text
            textColor = .black
            numberOfLines = 0
            font = UIFont.boldSystemFont(ofSize: 20)
            translatesAutoresizingMaskIntoConstraints = false
            numberOfLines = 2
        }
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
