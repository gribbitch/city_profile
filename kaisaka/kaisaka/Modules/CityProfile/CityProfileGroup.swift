//
//  CityProfileGroup.swift
//  kaisaka
//
//  Created by Jemina Sy on 2/16/26.
//

import Foundation

struct CityProfileGroup: Codable {
    let title: String
    let sections: [CityProfileSection]
}

extension CityProfileGroup {
    static let all: [CityProfileGroup] = CityProfileGroup.loadCityProfile(from: "city_profile")

    static func loadCityProfile(from fileName: String) -> [CityProfileGroup] {
        print("Get City Profile")
        guard let url = Bundle.main.url(forResource: fileName, withExtension: "json") else {
            print("JSON file not found")
            return []
        }

        do {
            let data = try Data(contentsOf: url)
            let cityProfile = try JSONDecoder().decode([CityProfileGroup].self, from: data)
            print("City Profile:", cityProfile)
            return cityProfile
        } catch {
            print("Error decoding JSON:", error)
            return []
        }
    }
}
