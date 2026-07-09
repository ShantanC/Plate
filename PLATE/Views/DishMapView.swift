import SwiftUI

/// 02 — The Dish Map (hero). Dish name as headline, a desaturated street-grid
/// map with numbered rank pins, and the ranked list below. Tap any pin to
/// select it on the map (the list scrolls to match); tap a list row to open
/// the spot. The whole thing is one screenshot-worthy spread.
struct DishMapView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var selected: Int = 1
    @State private var pinsAppeared = false
    @State private var showShare = false

    private let spots = PlateData.spicyRigatoni

    var body: some View {
        VStack(spacing: 0) {
            header
            mapSection
            listSection
        }
        .background(Plate.screen)
        .toolbar(.hidden, for: .navigationBar)
        .sheet(isPresented: $showShare) {
            ShareCardView()
        }
    }

    // MARK: Header

    private var header: some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack {
                Button { dismiss() } label: {
                    HStack(spacing: 12) {
                        Text("‹").font(PlateFont.display(17, .medium))
                        Text(PlateData.indexTitle)
                            .font(PlateFont.mono(11)).tracking(1.5)
                    }
                    .foregroundStyle(Plate.muted)
                }
                Spacer()
                Button { showShare = true } label: {
                    Image(systemName: "square.and.arrow.up")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundStyle(Plate.ink)
                }
            }
            .padding(.bottom, 16)

            DisplayLines(lines: ["Spicy", "Rigatoni"],
                         size: 46, tracking: -2, lineHeight: 0.90)

            Text(PlateData.dishSubhead)
                .font(PlateFont.mono(11)).tracking(1)
                .foregroundStyle(Plate.faint)
                .padding(.top, 14)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, 30)
        .padding(.top, 6)
        .padding(.bottom, 18)
    }

    // MARK: Map

    private var mapSection: some View {
        ZStack(alignment: .bottomLeading) {
            MapBaseCanvas()

            GeometryReader { geo in
                ForEach(spots) { spot in
                    // Tap gesture must wrap the pin *before* `.position`, or the
                    // hit area would fill the whole map and only the top pin
                    // would ever register a tap.
                    RankPin(spot: spot, selected: selected == spot.rank)
                        .contentShape(Circle())
                        .onTapGesture { select(spot.rank) }
                        .opacity(pinsAppeared ? 1 : 0)
                        .scaleEffect(pinsAppeared ? 1 : 0.35, anchor: .center)
                        .offset(y: pinsAppeared ? 0 : -12)
                        .animation(.spring(response: 0.5, dampingFraction: 0.72)
                            .delay(Double(spot.rank) * 0.05), value: pinsAppeared)
                        .position(x: geo.size.width * spot.x / 100,
                                  y: geo.size.height * spot.y / 100)
                        .zIndex(selected == spot.rank ? 100 : Double(13 - spot.rank))
                }
            }

            // Bottom fade
            LinearGradient(colors: [Plate.mapBG.opacity(0), Plate.mapBG.opacity(0.9)],
                           startPoint: .top, endPoint: .bottom)
                .frame(height: 52)
                .frame(maxWidth: .infinity, alignment: .bottom)
                .allowsHitTesting(false)

            // Legend
            HStack(spacing: 9) {
                Circle().fill(Plate.red).frame(width: 15, height: 15)
                Text("= #1 PICK")
                    .font(PlateFont.mono(10)).tracking(1)
                    .foregroundStyle(Plate.muted)
            }
            .padding(.leading, 20)
            .padding(.bottom, 12)
        }
        .frame(height: 300)
        .frame(maxWidth: .infinity)
        .background(Plate.mapBG)
        .clipped()
        .overlay(alignment: .top)    { Rectangle().fill(Plate.hair).frame(height: 1) }
        .overlay(alignment: .bottom) { Rectangle().fill(Plate.hair).frame(height: 1) }
        .onAppear { pinsAppeared = true }
    }

    // MARK: List

    private var listSection: some View {
        ScrollViewReader { proxy in
            ScrollView {
                LazyVStack(spacing: 0) {
                    ForEach(spots) { spot in
                        NavigationLink(value: Route.spot(spot)) {
                            SpotRow(spot: spot, selected: selected == spot.rank)
                        }
                        .buttonStyle(.plain)
                        .simultaneousGesture(TapGesture().onEnded { selected = spot.rank })
                        .id(spot.rank)
                    }
                }
                .padding(.top, 6)
                .padding(.bottom, 20)
            }
            .scrollIndicators(.hidden)
            .onChange(of: selected) { _, newValue in
                withAnimation(.easeInOut(duration: 0.25)) {
                    proxy.scrollTo(newValue, anchor: .center)
                }
            }
        }
    }

    private func select(_ rank: Int) {
        withAnimation(.easeOut(duration: 0.18)) { selected = rank }
    }
}

/// One row in the ranked list: token, name, distance, neighborhood, verdict.
private struct SpotRow: View {
    let spot: Spot
    let selected: Bool

    var body: some View {
        HStack(alignment: .top, spacing: 14) {
            ListToken(rank: spot.rank, selected: selected)
                .padding(.top, 2)

            VStack(alignment: .leading, spacing: 0) {
                HStack(alignment: .firstTextBaseline, spacing: 10) {
                    Text(spot.name)
                        .font(PlateFont.display(19, .bold))
                        .tracking(-0.4)
                        .foregroundStyle(Plate.ink)
                        .lineLimit(1)
                    Spacer(minLength: 0)
                    Text(spot.dist)
                        .font(PlateFont.mono(11))
                        .foregroundStyle(Plate.faint)
                        .fixedSize()
                }
                Text(spot.hood)
                    .font(PlateFont.mono(10)).tracking(1)
                    .foregroundStyle(Plate.faint)
                    .padding(.top, 5).padding(.bottom, 6)
                Text(spot.line)
                    .font(PlateFont.verdict(15))
                    .lineSpacing(15 * (1.35 - 1))
                    .foregroundStyle(Plate.verdictList)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .padding(.vertical, 15)
        .padding(.horizontal, 28)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(selected ? Plate.red.opacity(0.06) : .clear)
        .overlay(alignment: .leading) {
            Rectangle().fill(selected ? Plate.red : .clear).frame(width: 3)
        }
        .overlay(alignment: .bottom) {
            Rectangle().fill(Plate.hair2).frame(height: 1)
        }
        .contentShape(Rectangle())
    }
}
