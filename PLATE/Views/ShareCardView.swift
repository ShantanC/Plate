import SwiftUI
#if canImport(UIKit)
import UIKit
#endif

/// 04 — Share Card. A poster-quality, screenshot-ready object built to be
/// posted. Presented as a sheet with a real "Share" export (ImageRenderer).
struct ShareCardView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var posterImage: Image?

    var body: some View {
        VStack(spacing: 0) {
            // Sheet chrome
            HStack {
                Button("Close") { dismiss() }
                    .font(PlateFont.mono(13, .medium))
                    .foregroundStyle(Plate.muted)
                Spacer()
                if let posterImage {
                    ShareLink(item: posterImage,
                              preview: SharePreview("The Spicy Rigatoni Index — PLATE",
                                                    image: posterImage)) {
                        Label("Share", systemImage: "square.and.arrow.up")
                            .font(PlateFont.mono(13, .bold))
                    }
                    .tint(Plate.red)
                }
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 16)

            Spacer(minLength: 0)

            // The poster, scaled to fit the sheet width.
            GeometryReader { geo in
                let scale = min((geo.size.width - 40) / 512,
                                geo.size.height / 700)
                PosterCard()
                    .frame(width: 512, height: 700)
                    .scaleEffect(scale)
                    .frame(width: 512 * scale, height: 700 * scale)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            }

            Spacer(minLength: 0)
        }
        .background(Plate.mapBG)
        .onAppear { renderPoster() }
    }

    // ImageRenderer's init, `scale`, and `uiImage` are all @MainActor-isolated.
    @MainActor
    private func renderPoster() {
        let renderer = ImageRenderer(content: PosterCard().frame(width: 512, height: 700))
        renderer.scale = 3
        if let ui = renderer.uiImage {
            posterImage = Image(uiImage: ui)
        }
    }
}

/// The poster itself — fixed 512×700 so it renders identically on screen and
/// when exported to an image.
struct PosterCard: View {
    private let spots = PlateData.spicyRigatoni

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {

            // Masthead
            HStack {
                HStack(spacing: 9) {
                    Circle().fill(Plate.red).frame(width: 11, height: 11)
                    Text("PLATE").font(PlateFont.mono(12, .bold)).tracking(1.5)
                        .foregroundStyle(Plate.ink)
                }
                Spacer()
                Text("THE DEFINITIVE NYC INDEX")
                    .font(PlateFont.mono(12, .bold)).tracking(1.5)
                    .foregroundStyle(Plate.muted)
            }
            .padding(.bottom, 16)
            .overlay(alignment: .bottom) { Rectangle().fill(Plate.ink).frame(height: 2) }

            // Title
            VStack(alignment: .leading, spacing: 0) {
                Text("RANKED · 12 SPOTS")
                    .font(PlateFont.mono(12, .bold)).tracking(3)
                    .foregroundStyle(Plate.red)
                DisplayLines(lines: ["SPICY", "RIGATONI"],
                             size: 76, tracking: -3.5, lineHeight: 0.84)
                    .padding(.top, 14)
            }
            .padding(.top, 30)

            // Top 5
            VStack(spacing: 0) {
                ForEach(spots.prefix(5)) { spot in
                    HStack(spacing: 16) {
                        PosterToken(rank: spot.rank)
                        Text(spot.name)
                            .font(PlateFont.display(23, .bold)).tracking(-0.5)
                            .foregroundStyle(Plate.ink)
                            .frame(maxWidth: .infinity, alignment: .leading)
                        Text(spot.hood)
                            .font(PlateFont.mono(11)).tracking(1)
                            .foregroundStyle(Plate.faint)
                    }
                    .padding(.vertical, 11)
                    .overlay(alignment: .top) { Rectangle().fill(Plate.hair).frame(height: 1) }
                }
                Text("+ 7 MORE ON THE FULL MAP")
                    .font(PlateFont.mono(11)).tracking(1)
                    .foregroundStyle(Plate.faint)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.top, 11)
                    .overlay(alignment: .top) { Rectangle().fill(Plate.hair).frame(height: 1) }
            }
            .padding(.top, 32)

            Spacer(minLength: 0)

            // Footer
            HStack {
                Text("UPDATED JUL 2026")
                Spacer()
                Text("plate.nyc")
            }
            .font(PlateFont.mono(11)).tracking(1)
            .foregroundStyle(Plate.muted)
            .padding(.top, 16)
            .overlay(alignment: .top) { Rectangle().fill(Plate.ink).frame(height: 2) }
        }
        .padding(.horizontal, 42)
        .padding(.vertical, 40)
        .frame(width: 512, height: 700)
        .background(Plate.screen)
        .overlay(RoundedRectangle(cornerRadius: 6).strokeBorder(Plate.ink, lineWidth: 3))
        .clipShape(RoundedRectangle(cornerRadius: 6))
    }
}

#Preview {
    ShareCardView()
}
