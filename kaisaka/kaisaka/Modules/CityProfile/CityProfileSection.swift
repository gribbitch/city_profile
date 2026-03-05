//
//  CityProfileSection.swift
//  kaisaka
//
//  Created by Jemina Sy on 2/16/26.
//

import SwiftUI

struct CityProfileSection: Codable {
    let title: String
    let summary: String
    let image: String
    let cards: [CityProfileCard]
}

struct CityProfileCard: Codable {
    let title: String
    let contents: [CityProfileContent]
}

enum CityProfileContent: Codable {
    case text(TextString, alignment: String?)
    case textGroup([TextString], alignment: String?)
    case list([CityProfileContent], alignment: String?, spacing: CGFloat?)
    case table([[CityProfileContent]])
    case space(height: CGFloat?)

    enum CodingKeys: String, CodingKey {
        case type
        case value
        case height
        case alignment
        case spacing
    }

    enum ContentType: String, Codable {
        case text
        case textGroup
        case list
        case table
        case space
    }

    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)

        switch self {
        case .text(let text, let alignment):
            try container.encode(ContentType.text, forKey: .type)
            try container.encode(text, forKey: .value)
            try container.encodeIfPresent(alignment, forKey: .alignment)

        case .textGroup(let texts, let alignment):
            try container.encode(ContentType.textGroup, forKey: .type)
            try container.encode(texts, forKey: .value)
            try container.encodeIfPresent(alignment, forKey: .alignment)

        case .list(let items, let alignment, let spacing):
            try container.encode(ContentType.list, forKey: .type)
            try container.encode(items, forKey: .value)
            try container.encodeIfPresent(alignment, forKey: .alignment)
            try container.encodeIfPresent(spacing, forKey: .spacing)

        case .table(let rows):
            try container.encode(ContentType.table, forKey: .type)
            try container.encode(rows, forKey: .value)

        case .space(let height):
            try container.encode(ContentType.space, forKey: .type)
            try container.encodeIfPresent(height, forKey: .height)
        }
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let type = try container.decode(ContentType.self, forKey: .type)

        switch type {
        case .text:
            let text = try container.decode(TextString.self, forKey: .value)
            let alignment = try container.decodeIfPresent(String.self, forKey: .alignment)
            self = .text(text, alignment: alignment)

        case .textGroup:
            let texts = try container.decode([TextString].self, forKey: .value)
            let alignment = try container.decodeIfPresent(String.self, forKey: .alignment)
            self = .textGroup(texts, alignment: alignment)

        case .list:
            let items = try container.decode([CityProfileContent].self, forKey: .value)
            let alignment = try container.decodeIfPresent(String.self, forKey: .alignment)
            let spacing = try container.decodeIfPresent(CGFloat.self, forKey: .spacing)
            self = .list(items, alignment: alignment, spacing: spacing)

        case .table:
            let rows = try container.decode([[CityProfileContent]].self, forKey: .value)
            self = .table(rows)

        case .space:
            let height = try container.decodeIfPresent(CGFloat.self, forKey: .height)
            self = .space(height: height)
        }
    }
}

extension CityProfileContent {
    var frameAlignmentValue: Alignment {
        switch self {
        case .text(_, let alignment):
            return frameAlignment(alignment)

        case .textGroup(_, let alignment):
            return frameAlignment(alignment)

        case .list(_, let alignment, _):
            return frameAlignment(alignment)

        case .table:
            return .leading

        case .space:
            return .leading
        }
    }

    private func textAlignment(_ alignment: String?) -> TextAlignment {
        switch alignment?.lowercased() {
        case "center":
            return .center
        case "trailing", "right":
            return .trailing
        default:
            return .leading
        }
    }

    private func frameAlignment(_ alignment: String?) -> Alignment {
        switch alignment?.lowercased() {
        case "center":
            return .center
        case "trailing", "right":
            return .trailing
        default:
            return .leading
        }
    }

    private func horizontalAlignment(_ alignment: String?) -> HorizontalAlignment {
        switch alignment?.lowercased() {
        case "center":
            return .center
        case "trailing", "right":
            return .trailing
        default:
            return .leading
        }
    }

//    func contentAlignment() -> Alignment {
//        switch alignment?.lowercased() {
//
//        }
//    }

//    func contentAlignment() -> Alignment {
//        switch self {
//        case .text(_, let alignment),
//             .textGroup(_, let alignment),
//             .list(_, let alignment, _):
//
//            Logger.trace("alignment:", frameAlignment(alignment))
//            return frameAlignment(alignment)
//
//        case .table:
//            return .leading
//
//        case .space:
//            return .leading
//        }
//    }

    @ViewBuilder
    func render() -> some View {
        switch self {
        case .text(let textString, let alignment):
            textString.render()
                .fixedSize(horizontal: false, vertical: true)
                .frame(maxWidth: .infinity, alignment: frameAlignment(alignment))
                .multilineTextAlignment(textAlignment(alignment))

        case .textGroup(let textStrings, let alignment):
            let paragraph = textStrings
                    .map { $0.render() }
                    .reduce(Text(""), +)

            paragraph
                .fixedSize(horizontal: false, vertical: true) // allow wrapping
                .frame(maxWidth: .infinity, alignment: frameAlignment(alignment))
                .multilineTextAlignment(textAlignment(alignment))

        case .list(let items, let alignment, let spacing):
            VStack(alignment: horizontalAlignment(alignment), spacing: spacing ?? 0) {
                ForEach(Array(items.enumerated()), id: \.offset) { _, item in
                    HStack(alignment: .top, spacing: 4) {
                        Text("•")
                        AnyView(item.render())
                            .frame(maxWidth: .infinity, alignment: .leading)
                    }
                }
            }

        case .table(let rows):
            VStack (spacing: 0) {
                ForEach(Array(rows.enumerated()), id: \.offset) { rowIndex, row in
                    HStack {
                        ForEach(Array(row.enumerated()), id: \.offset) { colIndex, cell in
                            AnyView(cell.render())
                                .fixedSize(horizontal: false, vertical: true)
                                .frame(maxWidth: .infinity, alignment: cell.frameAlignmentValue)
//                                .padding(.horizontal, 10)
                                .padding(.vertical, 5)
//                                .overlay(
//                                    colIndex < row.count - 1
//                                    ? Rectangle().frame(width: 1).foregroundColor(Color.gray.opacity(0.3))
//                                    : nil,
//                                    alignment: .trailing
//                                )
                        }
                    }
                    .background(Color.white.opacity(0.02))
//                    .overlay(
//                        rowIndex < rows.count - 1
//                        ? Rectangle().frame(height: 1).foregroundColor(Color.gray.opacity(0.3))
//                        : nil,
//                        alignment: .bottom
//                    )
                }
            }
            .padding(.horizontal, 15)
            .padding(.vertical, 7)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(Color.gray, lineWidth: 1) // outer border
            )

        case .space(let height):
            Spacer()
                .frame(height: height ?? 16)
        }
    }
}

struct TextString: Codable {
    let text: String
    let bold: Bool?
    let italics: Bool?
    let colorHex: String?
    let colorText: String?
    let fontSize: CGFloat?
    let alignment: String?

    init(text: String,
         bold: Bool? = nil,
         italics: Bool? = nil,
         colorHex: String? = nil,
         colorText: String? = nil,
         fontSize: CGFloat? = nil,
         alignment: String? = nil
    ) throws {
        if colorHex != nil && colorText == nil {
            throw ValidationError.missingColorText
        }

        self.text = text
        self.bold = bold
        self.italics = italics
        self.colorHex = colorHex
        self.colorText = colorText
        self.fontSize = fontSize
        self.alignment = alignment
    }

    private func textAlignment() -> TextAlignment {
        switch alignment?.lowercased() {
        case "center":
            return .center
        case "trailing", "right":
            return .trailing
        default:
            return .leading
        }
    }

    private func horizontalAlignment() -> Alignment {
        switch alignment?.lowercased() {
        case "center":
            return .center
        case "trailing", "right":
            return .trailing
        default:
            return .leading
        }
    }
}

extension TextString {
    func render() -> Text {
        var t = Text(text)

        if let bold = bold, bold {
            t = t.bold()
        }

        if let italics = italics, italics {
            t = t.italic()
        }

        if let fontSize = fontSize {
            t = t.font(.system(size: fontSize))
        } else {
            t = t.font(.system(size: 16))
        }

        if let hex = colorHex, let color = Color(hex: hex) {
            t = t.foregroundColor(color)
        } else if let colorText = colorText {
            switch colorText.lowercased() {
            case "red": t = t.foregroundColor(.red)
            case "blue": t = t.foregroundColor(.blue)
            case "green": t = t.foregroundColor(.green)
            default: break
            }
        }

        return t
    }
}

enum ValidationError: Error {
    case missingColorText
}

//
//struct CityProfileContent {
//    let type: CityProfileContentType
//    let text: String
//    let textGroup: String
////    let contents:
//}
//
//enum CityProfileContentType {
//    case text
//    case textGroup
//}
