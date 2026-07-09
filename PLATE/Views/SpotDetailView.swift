import SwiftUI

/// 03 — Spot Detail. Tap a pin or row and land here: rank badge, the
/// Newsreader-italic verdict, a datasheet of the essentials, and directions.
struct SpotDetailView: View {
    let spot: Spot
    @Environment(\.dismiss) private var dismiss
    @Environment(\.openURL) private var openURL

    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                photo
                    .zIndex(1)
                content
            }
        }
        .background(Plate.screen)
        .scrollIndicators(.hidden)
        .toolbar(.hidden, for: .navigationBar)
        .ignoresSafeArea(edges: .top)
    }

    // MARK: Photo

    private var photo: some View {
        ZStack(alignment: .topLeading) {
            DiagonalStripes()
            Text("[ THE DISH — PHOTO ]")
                .font(PlateFont.mono(11)).tracking(1)
                .foregroundStyle(Plate.faint)
                .frame(maxWidth: .infinity, maxHeight: .infinity)

            Button { dismiss() } label: {
                Text("‹")
                    .font(PlateFont.display(20, .medium))
                    .foregroundStyle(Plate.ink)
            }
            .padding(.leading, 30)
            .padding(.top, 17)
            .padding(.top, safeTopInset)   // clear the real status bar
        }
        .frame(height: 344)
        .overlay(alignment: .bottomTrailing) {
            DetailToken(spot: spot)
                .padding(.trailing, 26)
                .offset(y: 30)             // hang over the seam (design: bottom -30)
        }
    }

    // MARK: Content

    private var content: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text("RANK \(spot.rankPad) / 12 · \(PlateData.indexTitle)")
                .font(PlateFont.mono(11, .bold)).tracking(2)
                .foregroundStyle(Plate.red)

            DisplayLines(lines: [spot.name],
                         size: 40, tracking: -1.6, lineHeight: 0.95)
                .padding(.top, 12)

            Text("\(spot.hood) · \(spot.dist)")
                .font(PlateFont.mono(12)).tracking(1)
                .foregroundStyle(Plate.faint)
                .padding(.top, 12)

            // Verdict
            Text(spot.line)
                .font(PlateFont.verdict(24))
                .lineSpacing(24 * (1.32 - 1))
                .foregroundStyle(Plate.verdictDetail)
                .fixedSize(horizontal: false, vertical: true)
                .padding(.leading, 18)
                .overlay(alignment: .leading) {
                    Rectangle().fill(Plate.red).frame(width: 3)
                }
                .padding(.top, 24)
                .padding(.bottom, 26)

            // Datasheet
            VStack(spacing: 0) {
                dataRow("THE ORDER", PlateData.theOrder)
                dataRow("THE WAIT", spot.wait)
                dataRow("RESERVATION", spot.resy)
            }
            .overlay(alignment: .top) { Rectangle().fill(Plate.hair).frame(height: 1) }

            // Actions
            HStack(spacing: 12) {
                Button(action: openDirections) {
                    Text("DIRECTIONS →")
                        .font(PlateFont.mono(13, .bold)).tracking(1)
                        .foregroundStyle(Plate.surface)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 17)
                        .background(Plate.red, in: RoundedRectangle(cornerRadius: 14, style: .continuous))
                }
                .buttonStyle(.plain)

                Button(action: openDirections) {
                    Text("↗")
                        .font(PlateFont.display(22, .medium))
                        .foregroundStyle(Plate.ink)
                        .frame(width: 56, height: 56)
                        .overlay(RoundedRectangle(cornerRadius: 14, style: .continuous)
                            .strokeBorder(Plate.ink, lineWidth: 2))
                }
                .buttonStyle(.plain)
            }
            .padding(.top, 26)
        }
        .padding(.horizontal, 30)
        .padding(.top, 28)
        .padding(.bottom, 40)
    }

    private func dataRow(_ label: String, _ value: String) -> some View {
        HStack {
            Text(label)
                .font(PlateFont.mono(12)).tracking(1)
                .foregroundStyle(Plate.faint)
            Spacer()
            Text(value)
                .font(PlateFont.mono(12, .medium))
                .foregroundStyle(Plate.ink)
        }
        .padding(.vertical, 15)
        .overlay(alignment: .bottom) { Rectangle().fill(Plate.hair).frame(height: 1) }
    }

    private func openDirections() {
        let q = "\(spot.name) \(spot.hood)".addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? ""
        if let url = URL(string: "https://maps.apple.com/?q=\(q)") { openURL(url) }
    }

    private var safeTopInset: CGFloat {
        #if canImport(UIKit)
        let scenes = UIApplication.shared.connectedScenes.compactMap { $0 as? UIWindowScene }
        return scenes.first?.keyWindow?.safeAreaInsets.top ?? 20
        #else
        return 20
        #endif
    }
}

/// The 76pt rank badge that hangs off the photo (#1 red, else ink).
private struct DetailToken: View {
    let spot: Spot
    var body: some View {
        Text("\(spot.rank)")
            .font(PlateFont.mono(32, .bold))
            .foregroundStyle(Plate.surface)
            .frame(width: 76, height: 76)
            .background(spot.rank == 1 ? Plate.red : Plate.ink, in: Circle())
            .overlay(Circle().strokeBorder(Plate.screen, lineWidth: 3))
            .shadow(color: Plate.ink.opacity(0.35), radius: 12, x: 0, y: 10)
    }
}

/// The stand-in "photo": editorial diagonal hatch, no stock food imagery.
struct DiagonalStripes: View {
    var body: some View {
        Canvas { ctx, size in
            ctx.fill(Path(CGRect(origin: .zero, size: size)), with: .color(Color(hex: "E4DCCA")))
            // 135° stripes, 22pt period, 11pt bands.
            let diag = size.width + size.height
            ctx.drawLayer { layer in
                layer.rotate(by: .degrees(-45))
                var x = -diag
                while x < diag {
                    layer.fill(Path(CGRect(x: x, y: -diag, width: 11, height: diag * 2)),
                               with: .color(Color(hex: "DCD3BF")))
                    x += 22
                }
            }
        }
    }
}

#if canImport(UIKit)
private extension UIWindowScene {
    var keyWindow: UIWindow? { windows.first { $0.isKeyWindow } }
}
#endif
