//
//  ButtonStyles.swift
//  kaisaka
//
//  Created by Jemina Sy on 1/7/26.
//

import SwiftUI

struct AppButtonStyleOptions: OptionSet {
    let rawValue: Int

    static let primary = AppButtonStyleOptions(rawValue: 1 << 0)
    static let secondary = AppButtonStyleOptions(rawValue: 1 << 1)
    static let rounded   = AppButtonStyleOptions(rawValue: 1 << 2)
}

struct KaisakaButtonStyle: ButtonStyle {
    var options: AppButtonStyleOptions
    var width: CGFloat? = nil
    var fullWidth: Bool = false

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .padding()
            .frame(
                maxWidth: fullWidth ? .infinity : width,
//                alignment: .center
            )
//            .frame(width: width)
            .background(backgroundColor())
            .foregroundColor(.white)
            .cornerRadius(options.contains(.rounded) ? 50 : 12)
            .opacity(configuration.isPressed ? 0.8 : 1)
    }

    private func backgroundColor() -> Color {
        if options.contains(.primary) { return (Color(hex: "#B20D1D") ?? Color.red) }
        if options.contains(.secondary) { return Color.indigo }
        return Color.indigo
    }
}

extension Button {
    func appStyle(
        _ options: AppButtonStyleOptions,
        width: CGFloat? = nil,
        geoWidth: CGFloat? = nil,
        fullWidth: Bool = false
    ) -> some View  {
        var buttonWidth: CGFloat = width ?? 0
        if let geo = geoWidth {
            buttonWidth = geo - 40
        }

        return self.buttonStyle(KaisakaButtonStyle(options: options, width: buttonWidth, fullWidth: fullWidth))
    }
}
