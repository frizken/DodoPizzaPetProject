//
//  TextFieldService.swift
//  pet_project
//
//  Created by Владимир Погосян on 31.12.2024.
//
import UIKit
import Foundation

class ATCTextField: UITextField {
    let padding = UIEdgeInsets(top: 0, left: 25, bottom: 0, right: 15)
    
    override open func textRect(forBounds bounds: CGRect) -> CGRect {
        return bounds.inset(by: padding)
    }
    override open func placeholderRect(forBounds bounds: CGRect) -> CGRect {
        return bounds.inset(by: padding)
    }
    override open func editingRect(forBounds bounds: CGRect) -> CGRect {
        return bounds.inset(by: padding)
    }
}
