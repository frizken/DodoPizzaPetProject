//
//  Enums.swift
//  DodoPizzaProject
//
//  Created by Владимир Погосян on 07.04.2025.
//

enum CategoryType: Int {
    case pizza = 0
    case combo
    case snacks
    
    func getNames() -> String {
        switch self {
        case .pizza: return "pizza"
        case .combo: return "combo"
        case .snacks: return "snacks"
        }
    }
}

