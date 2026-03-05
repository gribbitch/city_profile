//
//  CardButtonStyle.swift
//  kaisaka
//
//  Created by Jemina Sy on 1/21/26.
//

import SwiftUI

struct CardButtonStyle: ButtonStyle {
    var backgroundColor: Color = Color.white
    var cornerRadius: CGFloat = 12
    var shadowColor: Color = Color.black.opacity(0.1)
    var shadowRadius: CGFloat = 4
    var shadowYOffset: CGFloat = 2
    var borderColor: Color = .clear
    var borderWidth: CGFloat = 0
    var paddingInsets: EdgeInsets = EdgeInsets(top: 8, leading: 12, bottom: 8, trailing: 12)
    var scaleOnPress: CGFloat = 0.97
    var animation: Animation = .spring(response: 0.3, dampingFraction: 0.6)

    var width: CGFloat? = nil
    var height: CGFloat? = nil
    var fraction: CGFloat? = nil

    @ViewBuilder
    func makeBody(configuration: Configuration) -> some View {
        // If we're using a fractional width, we need container size; otherwise avoid GeometryReader
        if let fraction {
            GeometryReader { geo in
                let safeWidth = safeComputedWidth(containerWidth: geo.size.width, fraction: fraction)
                configuration.label
                    .padding(paddingInsets)
                    .frame(
                        width: safeWidth,
                        height: height,
                        alignment: .center
                    )
                    .background(backgroundColor)
                    .cornerRadius(cornerRadius)
                    .overlay(
                        RoundedRectangle(cornerRadius: cornerRadius)
                            .stroke(borderColor, lineWidth: borderWidth)
                    )
                    .shadow(color: shadowColor, radius: shadowRadius, y: shadowYOffset)
                    .scaleEffect(configuration.isPressed ? scaleOnPress : 1.0)
                    .animation(animation, value: configuration.isPressed)
            }
            .frame(height: height)
        } else {
            // Fixed width path doesn't depend on GeometryReader
            configuration.label
                .padding(paddingInsets)
                .frame(
                    width: width,
                    height: height,
                    alignment: .center
                )
                .background(backgroundColor)
                .cornerRadius(cornerRadius)
                .overlay(
                    RoundedRectangle(cornerRadius: cornerRadius)
                        .stroke(borderColor, lineWidth: borderWidth)
                )
                .shadow(color: shadowColor, radius: shadowRadius, y: shadowYOffset)
                .scaleEffect(configuration.isPressed ? scaleOnPress : 1.0)
                .animation(animation, value: configuration.isPressed)
        }
    }

    private func safeComputedWidth(containerWidth: CGFloat, fraction: CGFloat) -> CGFloat {
        // Ensure container size and fraction are sane and produce a finite, non-negative width
        let clampedFraction = fraction.isFinite ? max(0, fraction) : 0
        let base = containerWidth.isFinite ? max(0, containerWidth) : 0
        let value = base * clampedFraction
        // Avoid passing zero which can still be fine, but ensure it's finite
        return value.isFinite ? value : 0
    }

    private func sanitize(_ value: CGFloat?) -> CGFloat? {
        guard let v = value, v.isFinite, v >= 0 else { return nil }
        return v
    }
}

extension EdgeInsets {
    init(all: CGFloat) {
        self.init(top: all, leading: all, bottom: all, trailing: all)
    }
}
