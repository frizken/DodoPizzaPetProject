//
//  CountryCodes.swift
//  DodoPizzaProject
//
//  Created by Владимир Погосян on 12.04.2025.
//
import Foundation

struct CountryCodes {
    func getCountryCodes() -> [Country]{
        var countryArray = [Country]()
        var data: Data
        guard let fileURL = Bundle.main.url(forResource: "CountryCodes", withExtension: "json") else {
            print("Ошибка")
            return []
        }
        do {
            data = try Data(contentsOf: fileURL)
            let codes = try JSONDecoder().decode(CountryResponse.self, from: data)
            countryArray = codes.countries
            print(countryArray.count)
            return countryArray
        } catch {
            print(error.localizedDescription)
            
        }
        return countryArray
    }
}
