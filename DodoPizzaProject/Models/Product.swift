import Foundation

struct Product: Equatable, Hashable, Decodable {
    let name: String
    let detail: String
    let price: Int
    let image: String
    let type: String
    var size: String
}
