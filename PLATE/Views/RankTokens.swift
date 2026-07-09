import SwiftUI

/// Rank tiers drive size and color everywhere a number appears.
enum RankTier {
    case first        // #1  — large, electric red
    case podium       // 2–3 — solid ink
    case rest         // 4+  — quiet outline

    init(_ rank: Int) {
        if rank == 1 { self = .first }
        else if rank <= 3 { self = .podium }
        else { self = .rest }
    }
}

// MARK: - Map pin

/// A numbered pin on the map. Drops in by rank; grows a red halo when selected.
struct RankPin: View {
    let spot: Spot
    let selected: Bool
    var animateIn: Bool = true

    private var tier: RankTier { RankTier(spot.rank) }

    private var size: CGFloat {
        switch tier { case .first: return 46; case .podium: return 34; case .rest: return 26 }
    }
    private var fontSize: CGFloat {
        switch tier { case .first: return 18; case .podium: return 14; case .rest: return 11 }
    }

    var body: some View {
        Text("\(spot.rank)")
            .font(PlateFont.mono(fontSize, .bold))
            .foregroundStyle(foreground)
            .frame(width: size, height: size)
            .background(background, in: Circle())
            .overlay(Circle().strokeBorder(borderColor, lineWidth: borderWidth))
            .overlay {
                if selected {
                    Circle().strokeBorder(Plate.red.opacity(0.28), lineWidth: 4)
                        .frame(width: size + 8, height: size + 8)
                }
            }
            .shadow(color: tier == .first ? Plate.red.opacity(0.45) : .clear,
                    radius: 8, x: 0, y: 6)
            .zIndex(selected ? 50 : zBase)
    }

    private var background: Color {
        switch tier {
        case .first:  return Plate.red
        case .podium: return Plate.ink
        case .rest:   return Plate.screen
        }
    }
    private var foreground: Color {
        switch tier {
        case .first:  return Plate.surface
        case .podium: return Plate.screen
        case .rest:   return selected ? Plate.red : Plate.tokenMuted
        }
    }
    private var borderColor: Color {
        guard tier == .rest else { return .clear }
        return selected ? Plate.red : Plate.outline
    }
    private var borderWidth: CGFloat { tier == .rest ? 1.6 : 0 }
    private var zBase: Double {
        switch tier { case .first: return 30; case .podium: return 20; case .rest: return 10 }
    }
}

// MARK: - List token

/// The 30pt rank token used in the ranked list.
struct ListToken: View {
    let rank: Int
    let selected: Bool
    private var tier: RankTier { RankTier(rank) }

    var body: some View {
        Text("\(rank)")
            .font(PlateFont.mono(tier == .rest ? 12 : 13, .bold))
            .foregroundStyle(foreground)
            .frame(width: 30, height: 30)
            .background(background, in: Circle())
            .overlay(Circle().strokeBorder(borderColor, lineWidth: tier == .rest ? 1.6 : 0))
    }

    private var background: Color {
        switch tier { case .first: return Plate.red; case .podium: return Plate.ink; case .rest: return .clear }
    }
    private var foreground: Color {
        switch tier {
        case .first:  return Plate.surface
        case .podium: return Plate.screen
        case .rest:   return selected ? Plate.red : Plate.tokenMuted
        }
    }
    private var borderColor: Color {
        tier == .rest ? (selected ? Plate.red : Plate.outline) : .clear
    }
}

// MARK: - Poster token

/// The 34pt token on the share-card poster (#1 red, everything else ink).
struct PosterToken: View {
    let rank: Int
    var body: some View {
        Text("\(rank)")
            .font(PlateFont.mono(15, .bold))
            .foregroundStyle(rank == 1 ? Plate.surface : Plate.screen)
            .frame(width: 34, height: 34)
            .background(rank == 1 ? Plate.red : Plate.ink, in: Circle())
    }
}
