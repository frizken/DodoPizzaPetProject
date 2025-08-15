//
//  CartManager.swift
//  DodoPizzaProject
//
//  Created by Владимир Погосян on 06.04.2025.
//
import UIKit

protocol ICartManager {
    func addProduct(_ product: Product)
    func getCost() -> Int
    func removeProduct(_ product: Product) -> Int
    func cartProductsIsEmpty() -> Bool
    func getCartProducts() -> [Product: Int]
    func getProductCount(model: Product) -> String
    func clearCart()
    func getProductPrice(model: Product?) -> Int
}

class CartManager: ICartManager {
    
    
    init() {}
    
    private var cartProducts: [Product: Int] = [:]
    
    func addProduct(_ product: Product) {
        cartProducts[product, default: 0] += 1
    }
    
    func getProductCount(model: Product) -> String {
        return cartProducts[model]!.description
    }
    func getProductPrice(model: Product?) -> Int {
        guard let product = model,let model = cartProducts[product] else { return 0 }
        return model * product.price
    }
    
    func getCost() -> Int {
        var sum: Int = 0
        for (key, value) in cartProducts {
            sum += key.price * value
        }
        return sum
    }
    
    
    func removeProduct(_ product: Product) -> Int {
        guard var currentCount = cartProducts[product] else { return 0 }
        currentCount -= 1
        
        if currentCount > 0 {
            cartProducts[product] = currentCount
        } else {
            cartProducts.removeValue(forKey: product)
        }
        return currentCount
    }
    
    func cartProductsIsEmpty() -> Bool {
        return cartProducts.isEmpty ? true : false
    }

    func getCartProducts() -> [Product: Int] {
        return cartProducts
    }
    func clearCart(){
        self.cartProducts = [:]
    }
    
}
