//
//  AppFont.swift
//  kaisaka
//
//  Created by Jemina Sy on 1/12/26.
//

import SwiftUI

let sizes: [CGFloat] = [ 12, 14, 16, 20, 24, 32, 48, 60 ]

enum FontFamily {
    case body   // Figtree
    case header // Atkinson Hyperlegible
}

enum AppFont {
    case regular, semibold, bold
    // Return SwiftUI Font for a given size index and font family
    func size(_ i: Int, family: FontFamily = .body, italic: Bool = false) -> Font {
        let fontName: String

        switch family {
        case .body:
            // Atkinson Hyperlegible
            switch self {
            case .regular:    fontName = italic ? "AtkinsonHyperlegibleNext-RegularItalic" : "AtkinsonHyperlegibleNext-Regular"
            case .semibold:   fontName = italic ? "AtkinsonHyperlegibleNext-SemiBoldItalic" : "AtkinsonHyperlegibleNext-SemiBold"
            case .bold:       fontName = italic ? "AtkinsonHyperlegibleNext-BoldItalic" : "AtkinsonHyperlegibleNext-Bold"
            }
        case .header:
            fontName = "AtkinsonHyperlegibleNext-ExtraBold"
            // Figtree
//            switch self {
//            case .regular:    fontName = "Figtree-Regular"
//            case .medium:     fontName = "Figtree-Medium"
//            case .semibold:   fontName = "Figtree-SemiBold"
//            case .bold:       fontName = "Figtree-Bold"
//            case .extrabold:  fontName = "Figtree-ExtraBold"
//            }
        }

        return .custom(fontName, size: sizes[i])
    }
}
