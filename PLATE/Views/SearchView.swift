import SwiftUI

/// 01 — Search / the cover. A single confident prompt over a hairline
/// list of featured indexes. Feels like the cover of a printed guide.
struct SearchView: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {

                // Wordmark
                HStack(spacing: 11) {
                    Circle().fill(Plate.red).frame(width: 9, height: 9)
                    Text("PLATE — THE NYC INDEX")
                        .font(PlateFont.mono(12)).tracking(1.5)
                        .foregroundStyle(Plate.faint)
                }
                .padding(.bottom, 34)

                // Prompt
                DisplayLines(lines: ["What do", "you want", "to eat?"],
                             size: 52, tracking: -2.5, lineHeight: 0.94)

                // Search field
                HStack(spacing: 12) {
                    Text("search a dish…")
                        .font(PlateFont.mono(15))
                        .foregroundStyle(Plate.faint)
                        .frame(maxWidth: .infinity, alignment: .leading)
                    Text("→")
                        .font(PlateFont.display(20, .extraBold))
                        .foregroundStyle(Plate.surface)
                        .frame(width: 38, height: 38)
                        .background(Plate.red, in: RoundedRectangle(cornerRadius: 10, style: .continuous))
                }
                .padding(.vertical, 16)
                .padding(.horizontal, 18)
                .background(Plate.surface, in: RoundedRectangle(cornerRadius: 15, style: .continuous))
                .overlay(RoundedRectangle(cornerRadius: 15, style: .continuous)
                    .strokeBorder(Plate.ink, lineWidth: 2))
                .padding(.top, 30)

                // Section rule
                HStack(spacing: 12) {
                    Text("FEATURED INDEXES")
                        .font(PlateFont.mono(11)).tracking(2)
                        .foregroundStyle(Plate.muted)
                    Rectangle().fill(Plate.hair).frame(height: 1)
                }
                .padding(.top, 40)
                .padding(.bottom, 6)

                // Featured list
                VStack(spacing: 0) {
                    ForEach(PlateData.featured) { f in
                        featuredRow(f)
                    }
                }
                .padding(.top, 6)
            }
            .padding(.horizontal, 34)
            .padding(.top, 8)
            .padding(.bottom, 40)
        }
        .background(Plate.screen)
        .scrollIndicators(.hidden)
        .toolbar(.hidden, for: .navigationBar)
    }

    @ViewBuilder
    private func featuredRow(_ f: FeaturedIndex) -> some View {
        let content = FeaturedRowContent(f: f)
        if f.active {
            NavigationLink(value: Route.dishMap) { content }
                .buttonStyle(.plain)
        } else {
            // Seeded but not yet live — quietly non-interactive.
            content.opacity(0.85)
        }
    }
}

private struct FeaturedRowContent: View {
    let f: FeaturedIndex

    var body: some View {
        HStack(alignment: .firstTextBaseline, spacing: 14) {
            Text(f.n)
                .font(PlateFont.mono(13, .bold))
                .foregroundStyle(f.active ? Plate.red : Plate.faint)
                .frame(width: 26, alignment: .leading)

            VStack(alignment: .leading, spacing: 7) {
                Text(f.name)
                    .font(PlateFont.display(23, .bold))
                    .tracking(-0.6)
                    .foregroundStyle(Plate.ink)
                Text(f.meta)
                    .font(PlateFont.mono(11)).tracking(0.5)
                    .foregroundStyle(Plate.faint)
            }
            .frame(maxWidth: .infinity, alignment: .leading)

            if !f.tag.isEmpty {
                Text(f.tag)
                    .font(PlateFont.mono(9, .bold)).tracking(1)
                    .foregroundStyle(Plate.surface)
                    .padding(.vertical, 4).padding(.horizontal, 7)
                    .background(Plate.red, in: RoundedRectangle(cornerRadius: 5, style: .continuous))
            }
        }
        .padding(.vertical, 18)
        .padding(.horizontal, 14)
        .background(
            RoundedRectangle(cornerRadius: 12, style: .continuous)
                .fill(f.active ? Plate.red.opacity(0.05) : .clear)
        )
        .overlay(alignment: .bottom) {
            Rectangle().fill(Plate.hair2).frame(height: 1)
        }
        .contentShape(Rectangle())
    }
}
