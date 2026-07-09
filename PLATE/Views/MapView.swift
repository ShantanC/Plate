import SwiftUI

/// The desaturated, near-monochrome street-grid base map.
/// Reproduces the design's SVG (viewBox 390×300, `preserveAspectRatio: slice`)
/// so the numbered rank pins pop hard against it.
struct MapBaseCanvas: View {
    var body: some View {
        Canvas { ctx, size in
            // "slice": scale to cover, centered, cropped by the frame.
            let s = max(size.width / 390.0, size.height / 300.0)
            let ox = (size.width - 390.0 * s) / 2
            let oy = (size.height - 300.0 * s) / 2
            ctx.translateBy(x: ox, y: oy)
            ctx.scaleBy(x: s, y: s)

            // Land
            ctx.fill(Path(CGRect(x: 0, y: 0, width: 390, height: 300)),
                     with: .color(Plate.mapBG))

            // Rotated street grid (-28° about 195,150)
            ctx.drawLayer { layer in
                layer.translateBy(x: 195, y: 150)
                layer.rotate(by: .degrees(-28))
                layer.translateBy(x: -195, y: -150)

                var grid = Path()
                var x = -140.0
                while x <= 540 { grid.move(to: CGPoint(x: x, y: -160)); grid.addLine(to: CGPoint(x: x, y: 460)); x += 25 }
                var y = -140.0
                while y <= 460 { grid.move(to: CGPoint(x: -140, y: y)); grid.addLine(to: CGPoint(x: 540, y: y)); y += 21 }
                layer.stroke(grid, with: .color(Plate.gridLine), lineWidth: 1)

                var aves = Path()
                for ax in [-40.0, 50, 140, 230, 320] {
                    aves.move(to: CGPoint(x: ax, y: -160)); aves.addLine(to: CGPoint(x: ax, y: 460))
                }
                layer.stroke(aves, with: .color(Plate.gridAve), lineWidth: 2.6)
            }

            // Park
            ctx.fill(Path(roundedRect: CGRect(x: 236, y: 40, width: 60, height: 118), cornerRadius: 3),
                     with: .color(Plate.park))

            // Water (river + harbor)
            var river = Path()
            river.move(to: CGPoint(x: 330, y: -10)); river.addLine(to: CGPoint(x: 410, y: -10))
            river.addLine(to: CGPoint(x: 410, y: 320)); river.addLine(to: CGPoint(x: 372, y: 320)); river.closeSubpath()
            ctx.fill(river, with: .color(Plate.water))

            var harbor = Path()
            harbor.move(to: CGPoint(x: -10, y: 262)); harbor.addLine(to: CGPoint(x: 410, y: 300))
            harbor.addLine(to: CGPoint(x: 410, y: 320)); harbor.addLine(to: CGPoint(x: -10, y: 320)); harbor.closeSubpath()
            ctx.fill(harbor, with: .color(Plate.water))
        }
        .drawingGroup()
    }
}
