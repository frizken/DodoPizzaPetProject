//
//  ProductsService.swift
//  DodoPizz
//
//  Created by Владимир Погосян on 13.03.2025.
//
import UIKit
import Foundation

protocol IProductsService {
    func loadAllData(completion: @escaping () -> Void) async 
    func getBanners() -> [Banner]
    func allProducts() -> [Product]
    func getPopularsProducts() -> [Product]
}

class ProductsService: IProductsService {
    private let networkManager: INetworkManager
    
    init(networkManager: INetworkManager) {
        self.networkManager = networkManager
    }
    
    
    private var banners: [Banner] = []
    private var pizzas: [Product] = []
    private var combos: [Product] = []
    private var snacks: [Product] = []
    
    // Загрузка всех данных
    func loadAllData(completion: @escaping () -> Void) async {
        
        let dispatchGroup = DispatchGroup()
        
        dispatchGroup.enter()
        self.banners = await networkManager.getBanners()
        dispatchGroup.leave()
        
        dispatchGroup.enter()
        self.pizzas = await networkManager.getProducts(route: .pizzas)
        dispatchGroup.leave()
        
        dispatchGroup.enter()
        self.combos = await networkManager.getProducts(route: .combos)
        dispatchGroup.leave()
        
        dispatchGroup.enter()
        self.snacks = await networkManager.getProducts(route: .snacks)
        dispatchGroup.leave()
        
        dispatchGroup.notify(queue: .main) {
            completion()
        }
    }
    
    func getBanners() -> [Banner] {
        return banners
    }
    
    func allProducts() -> [Product] {
        return pizzas + combos + snacks
    }
    
    func getPopularsProducts() -> [Product] {
        var result = [Product]()
        while result.count < 3 {
            if let random = allProducts().randomElement(), !result.contains(random) {
                result.append(random)
            }
        }
        return result
    }
    
}

