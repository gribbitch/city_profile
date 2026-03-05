//
//  ColorText.swift
//  kaisaka
//
//  Created by Jemina Sy on 2/16/26.
//

import SwiftUI

extension Color {
    init?(colorString: String) {
        switch colorString.lowercased() {
        case "red": self = .red
        case "blue": self = .blue
        case "green": self = .green
        case "black": self = .black
        case "white": self = .white
        case "gray": self = .gray
        case "yellow": self = .yellow
        case "orange": self = .orange
        case "purple": self = .purple
        case "pink": self = .pink
        default: return nil
        }
    }
}
