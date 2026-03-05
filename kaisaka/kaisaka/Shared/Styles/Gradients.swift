//
//  Gradients.swift
//  kaisaka
//
//  Created by Jemina Sy on 1/22/26.
//

import SwiftUI

extension LinearGradient {
    static let purpleRedOverlay = LinearGradient(
        gradient: Gradient(stops: [
            .init(color: Color(hex: "#FF5A57")?.opacity(0.7) ?? .white, location: 0.0582),
            .init(color: Color(hex: "#B20D1D")?.opacity(0.7) ?? .white, location: 0.3987),
            .init(color: Color(hex: "#6700A3")?.opacity(0.7) ?? .white, location: 1.0)
        ]),
        startPoint: UnitPoint(x: 0.8, y: 0),
        endPoint: UnitPoint(x: 0.2, y: 1)
    )

    static let redHeavyOverlay = LinearGradient(
        stops: [
            .init(color: Color(hex: "#FF5A57")?.opacity(0.7) ?? .white, location: 0.0482),
            .init(color: Color(hex: "#B20D1D")?.opacity(0.7) ?? .white, location: 0.7315),
            .init(color: Color(hex: "#6700A3")?.opacity(0.7) ?? .white, location: 1.0)
        ],
        startPoint: .bottomTrailing,
        endPoint: .topLeading
    )

    static let redOverlay = LinearGradient(
        gradient: Gradient(stops: [
            .init(color: Color(hex: "#FFFFFF")?.opacity(0.1) ?? .white, location: 0.0001),
            .init(color: Color(hex: "#FF5A57")?.opacity(0.5) ?? .white, location: 0.3987),
            .init(color: Color(hex: "#B20D1D")?.opacity(0.8) ?? .white, location: 1),
        ]),
        startPoint: .trailing,
        endPoint: .leading
    )

    static let redPurpleOverlay = LinearGradient(
        stops: [
            .init(color: Color(hex: "#FFFFFF")?.opacity(0.1) ?? .white, location: 0.0001),
            .init(color: Color(hex: "#FF5A57")?.opacity(0.7) ?? .white, location: 0.3987),
            .init(color: Color(hex: "#B20D1D")?.opacity(0.7) ?? .white, location: 0.8915),
            .init(color: Color(hex: "#6700A3")?.opacity(0.7) ?? .white, location: 1.0)
        ],
        startPoint: .trailing,
        endPoint: .leading
    )

    static let blackFadeOverlay = LinearGradient(
        gradient: Gradient(stops: [
            .init(color: Color(red: 0/255, green: 0/255, blue: 0/255).opacity(0.0), location: 0.62),
            .init(color: Color(red: 0/255, green: 0/255, blue: 0/255), location: 1.0)
        ]),
        startPoint: .top,
        endPoint: .bottom
    )
}
