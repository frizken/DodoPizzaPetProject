import Foundation

enum ProductRoute: String {
    case pizzas = "pizzas"
    case combos = "combos"
    case snacks = "snacks"
}

protocol INetworkManager {
    func getProducts(route: ProductRoute) async -> [Product]
    func getBanners() async -> [Banner]
    func allProducts() async -> [Product]
    func getPopularsProducts() async -> [Product]
}

class HttpService: INetworkManager {
    private let baseUrl = "http://localhost:3001/"
    
    private func getData<T: Decodable>(_ endpoint: String, decodeTo type: [T].Type) async throws -> [T] {
        guard let url = URL(string: "\(baseUrl)\(endpoint)") else {
            print("ошибка URL!")
            return []
        }
        
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard let httpResponse = response as? HTTPURLResponse,
              httpResponse.statusCode == 200 else {
            throw URLError(.badServerResponse)
        }
        return try JSONDecoder().decode([T].self, from: data)
    }
    
    func getProducts(route: ProductRoute) async -> [Product]{
        do {
            return try await getData(route.rawValue, decodeTo: [Product].self)
        } catch {
            print(error.localizedDescription)
            return []
        }
        
    }
    
    func getBanners() async -> [Banner] {
        do {
            return try await getData("banners", decodeTo: [Banner].self)
        } catch {
            print(error.localizedDescription)
            return []
        }
    }
    
    
    func allProducts() async -> [Product] {
        async let pizzas = getProducts(route: .pizzas)
        async let combos = getProducts(route: .combos)
        async let snacks = getProducts(route: .snacks)
        let result = await pizzas + combos + snacks
        return result
    }
    
    func getPopularsProducts() async -> [Product] {
        var result = [Product]()
        while result.count < 3 {
            if let random = await allProducts().randomElement() {
                if !result.contains(random){
                    result.append(random)
                }
            }
        }
        return result
    }
}




