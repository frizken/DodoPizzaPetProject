//
//  Animations.swift
//  DodoPizzaProject
//
//  Created by Владимир Погосян on 06.04.2025.
//
import UIKit

class Animations {
    func animationForButtons<T: UIView>(_ name: T) {
        UIView.animate(withDuration: 0.1, animations: { [weak self] in
            guard self != nil else { return }
            name.transform = CGAffineTransform(scaleX: 0.95, y: 0.95)
        }) { _ in
            UIView.animate(withDuration: 0.1) { [weak self] in
                guard self != nil else { return }
                name.transform = .identity
            }
        }
    }
}
