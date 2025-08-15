

struct CountryResponse: Decodable, Hashable {
    let countries: [Country]
}

// MARK: - CountryElement
struct Country: Decodable, Hashable {
    let code, name: String
}
