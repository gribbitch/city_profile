//
//  Color+HexValueInitializer.swift
//  kaisaka
//
//  Created by Jerome Rodriguez on 28/1/2026.
//

import SwiftUI
import UIKit

extension Color {
    init?(hex: String) {
        let r, g, b, a: CGFloat

        var hexColor = hex
        if hexColor.hasPrefix("#") {
            hexColor = String(hexColor.dropFirst())
        }

        let scanner = Scanner(string: hexColor)
        var hexNumber: UInt64 = 0

        guard scanner.scanHexInt64(&hexNumber) else { return nil }

        if hexColor.count == 6 {
            r = CGFloat((hexNumber & 0xff0000) >> 16) / 255
            g = CGFloat((hexNumber & 0x00ff00) >> 8) / 255
            b = CGFloat((hexNumber & 0x0000ff) >> 0) / 255
            a = 1.0 // Default to full opacity
        } else if hexColor.count == 8 {
            r = CGFloat((hexNumber & 0xff000000) >> 24) / 255
            g = CGFloat((hexNumber & 0x00ff0000) >> 16) / 255
            b = CGFloat((hexNumber & 0x0000ff00) >> 8) / 255
            a = CGFloat((hexNumber & 0x000000ff) >> 0) / 255
        } else {
            return nil
        }

        self.init(red: r, green: g, blue: b, opacity: a)
    }
}
