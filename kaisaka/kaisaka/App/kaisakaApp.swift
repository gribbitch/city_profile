//
//  kaisakaApp.swift
//  kaisaka
//
//  Created by Jemina Sy on 1/6/26.
//

import SwiftUI
import GoogleMaps
import GooglePlaces

@main
struct kaisakaApp: App {

    var body: some Scene {
        WindowGroup {
            CityProfileView()
                .preferredColorScheme(.light)
        }
    }
}
