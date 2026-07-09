import SwiftUI

/// Navigation targets pushed onto the stack.
enum Route: Hashable {
    case dishMap
    case spot(Spot)
}

/// App root — a single navigation stack:
/// Search → Dish Map → Spot Detail, with the Share Card presented as a sheet.
struct RootView: View {
    var body: some View {
        NavigationStack {
            SearchView()
                .navigationDestination(for: Route.self) { route in
                    switch route {
                    case .dishMap:
                        DishMapView()
                    case .spot(let spot):
                        SpotDetailView(spot: spot)
                    }
                }
        }
        .tint(Plate.red)
    }
}

#Preview {
    RootView()
}
