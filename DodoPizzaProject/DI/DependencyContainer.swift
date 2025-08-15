//
//  DependencyContainer.swift
//  DodoPizzaProject
//
//  Created by Владимир Погосян on 08.05.2025.
//
import CoreLocation
import UIKit

final class DependencyContainer {
    static let shared = DependencyContainer()
    
    let productService: IProductsService
    let networkManager: INetworkManager
    let cartManager: ICartManager
    let screenFactory: ScreenFactory
    let coordinator: ICoordinator
    let geocoder: CLGeocoder
    let locationManager: CLLocationManager
    
    init() {
        networkManager = HttpService()
        productService = ProductsService(networkManager: networkManager)
        cartManager = CartManager()
        screenFactory = ScreenFactory()
        coordinator = AppCoordinator(navigationController: UINavigationController(), screenFactory: screenFactory)
        geocoder = CLGeocoder()
        locationManager = CLLocationManager()
        screenFactory.di = self
    }
}

final class ScreenFactory {
    
    weak var di: DependencyContainer!

    func makeMenuScreen() -> MenuVC {
        let menuVC = MenuVC(cartManager: di.cartManager, productService: di.productService, coordinator: di.coordinator)        
        return menuVC
    }
    
    func makeCartScreen() -> CartVC {
        return CartVC(cartManager: di.cartManager, products: di.cartManager.getCartProducts())
    }
    func makeProductScreen() -> ProductDetailVC {
        return ProductDetailVC(cartManager: di.cartManager)
    }
    func makeMapScreen() -> MapVC {
        return MapVC(geocoder: di.geocoder, locationManager: di.locationManager)
    }
    
    func makeProductsIngredientsScreen() -> ProductIngredientsVC {
        return ProductIngredientsVC()
    }
    
    func makeLoginScreen() -> LoginVC {
        return LoginVC(coordinator: di.coordinator)
    }
    
    func makePhoneNumberScreen() -> PhoneNumberVC {
        return PhoneNumberVC(coordinator: di.coordinator)
    }
    
    func makeSelectedCountryScreen() -> SelectedCountryVC {
        return SelectedCountryVC()
    }
}


