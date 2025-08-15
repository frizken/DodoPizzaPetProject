//
//  Coordinator.swift
//  DodoPizzaProject
//
//  Created by Владимир Погосян on 18.06.2025.
//
import UIKit
import Foundation

protocol ICoordinator: AnyObject {
    func start()
    func showProductScreen(_ product: Product)
    func showCartScreen()
    func showMapScreen()
    func showProductIngredientsScreen()
    func showLoginScreen()
    func showPhoneNumberScreen()
    func showSelectedCountryScreen()
}

class AppCoordinator: ICoordinator {
    
    var navigationController: UINavigationController
    var screenFactory: ScreenFactory
    
    init(navigationController: UINavigationController, screenFactory: ScreenFactory) {
        self.navigationController = navigationController
        self.screenFactory = screenFactory
    }
    
    
    func start() {
        let menuVC = di.screenFactory.makeMenuScreen()
        menuVC.coordinator = self
        navigationController.pushViewController(menuVC, animated: true)
    }
    
    func showProductScreen(_ product: Product) {
        let productDetail = di.screenFactory.makeProductScreen()
        productDetail.coordinator = self
        productDetail.modalPresentationStyle = .fullScreen
        productDetail.sendModel(product)
        navigationController.present(productDetail, animated: true)
    }
    
    func showCartScreen(){
        let cartVC = di.screenFactory.makeCartScreen()
        cartVC.coordinator = self
        cartVC.modalPresentationStyle = .fullScreen
        navigationController.present(cartVC, animated: true)
    }
    func showMapScreen(){
        let mapScreen = di.screenFactory.makeMapScreen()
        mapScreen.coordinator = self
        mapScreen.modalPresentationStyle = .fullScreen
        navigationController.present(mapScreen, animated: true)
    }
    
    func showProductIngredientsScreen(){
        let productsIngredient = di.screenFactory.makeProductsIngredientsScreen()
        productsIngredient.coordinator = self
        navigationController.pushViewController(productsIngredient, animated: true)
    }
    
    func showLoginScreen(){
        let loginScreen = di.screenFactory.makeLoginScreen()
        loginScreen.coordinator = self
        navigationController.present(loginScreen, animated: true)
    }
    
    func showPhoneNumberScreen(){
        let phoneNumberScreen = di.screenFactory.makePhoneNumberScreen()
        phoneNumberScreen.coordinator = self
        navigationController.present(phoneNumberScreen, animated: true)
    }
    
    func showSelectedCountryScreen() {
        let selectedCountryScreen = di.screenFactory.makeSelectedCountryScreen()
        selectedCountryScreen.coordinator = self
        navigationController.pushViewController(selectedCountryScreen, animated: true)
    }
}
