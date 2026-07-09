import SwiftUI

// MARK: - Color palette
//
// The PLATE system: warm paper, near-black ink, one electric rank-red.
// Values are lifted verbatim from the design source so the app matches
// the field-guide mockup exactly.

extension Color {
    init(hex: String) {
        let s = hex.trimmingCharacters(in: CharacterSet(charactersIn: "#"))
        var v: UInt64 = 0
        Scanner(string: s).scanHexInt64(&v)
        let r, g, b, a: Double
        switch s.count {
        case 8: // RRGGBBAA
            r = Double((v >> 24) & 0xFF) / 255
            g = Double((v >> 16) & 0xFF) / 255
            b = Double((v >> 8) & 0xFF) / 255
            a = Double(v & 0xFF) / 255
        default: // RRGGBB
            r = Double((v >> 16) & 0xFF) / 255
            g = Double((v >> 8) & 0xFF) / 255
            b = Double(v & 0xFF) / 255
            a = 1
        }
        self.init(.sRGB, red: r, green: g, blue: b, opacity: a)
    }
}

enum Plate {
    // Backgrounds
    static let screen     = Color(hex: "F3EDDF")   // phone screen paper
    static let surface    = Color(hex: "F5F0E6")   // inset fields / cream on ink
    static let mapBG      = Color(hex: "ECE5D4")

    // Ink + accent
    static let ink        = Color(hex: "17130F")
    static let red        = Color(hex: "EA2E1B")
    static let redDark    = Color(hex: "B71F10")

    // Muted greys
    static let muted      = Color(hex: "6E675A")   // labels
    static let faint      = Color(hex: "9A9282")   // metadata
    static let tokenMuted = Color(hex: "8F8878")   // rank 4+ numerals
    static let outline    = Color(hex: "C9C0AE")   // rank 4+ pin/token border

    // Hairlines
    static let hair       = Color(hex: "DDD5C4")
    static let hair2      = Color(hex: "E4DCCA")

    // Map elements
    static let gridLine   = Color(hex: "E3DBC8")
    static let gridAve    = Color(hex: "D8CFB9")
    static let park       = Color(hex: "DBE0C6")
    static let water      = Color(hex: "DADFD9")

    // Verdict inks (Newsreader italic)
    static let verdictList   = Color(hex: "4A453B")
    static let verdictDetail = Color(hex: "2A261F")
}

// MARK: - Typography
//
// Bricolage Grotesque (display) · JetBrains Mono (datasheet metadata)
// · Newsreader italic (the critic's verdict lines).
// Font.custom falls back to the system font automatically if a face is
// missing, so the layout never breaks.

enum PlateFont {
    enum Bric: String {
        case light     = "BricolageGrotesque48pt-Light"
        case medium    = "BricolageGrotesque48pt-Medium"
        case bold      = "BricolageGrotesque48pt-Bold"
        case extraBold = "BricolageGrotesque48pt-ExtraBold"
    }
    enum Mono: String {
        case regular = "JetBrainsMono-Regular"
        case medium  = "JetBrainsMono-Medium"
        case bold    = "JetBrainsMono-Bold"
    }
    enum News: String {
        case italic       = "Newsreader18pt-Italic"
        case mediumItalic = "Newsreader18pt-MediumItalic"
    }

    /// Display grotesque — dish names, headlines, rankings.
    static func display(_ size: CGFloat, _ w: Bric = .extraBold) -> Font {
        .custom(w.rawValue, fixedSize: size)
    }
    /// Datasheet monospace — rank numbers, neighborhoods, distances, labels.
    static func mono(_ size: CGFloat, _ w: Mono = .medium) -> Font {
        .custom(w.rawValue, fixedSize: size)
    }
    /// Newsreader italic — the one witty verdict line.
    static func verdict(_ size: CGFloat, _ w: News = .italic) -> Font {
        .custom(w.rawValue, fixedSize: size)
    }
}

// MARK: - Tight display headlines
//
// The design leans on very tight leading (line-height .84–.95). SwiftUI's
// `lineSpacing` can't go below the font's natural leading, so we render each
// line as its own Text in a VStack with negative spacing to hit it exactly.

struct DisplayLines: View {
    let lines: [String]
    let size: CGFloat
    var weight: PlateFont.Bric = .extraBold
    var tracking: CGFloat = 0
    var lineHeight: CGFloat = 1
    var color: Color = Plate.ink

    var body: some View {
        VStack(alignment: .leading, spacing: size * (lineHeight - 1)) {
            ForEach(Array(lines.enumerated()), id: \.offset) { _, line in
                Text(line)
                    .font(PlateFont.display(size, weight))
                    .tracking(tracking)
                    .foregroundStyle(color)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
    }
}
