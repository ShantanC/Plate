import SwiftUI

/// A single ranked place for one dish. Positions `x`/`y` are percentages
/// (0–100) locating the pin on the stylized map, matching the design.
struct Spot: Identifiable, Hashable {
    let rank: Int
    let name: String
    let hood: String
    let dist: String
    let x: Double
    let y: Double
    let wait: String
    let resy: String
    let line: String   // the critic's verdict

    var id: Int { rank }
    /// Zero-padded rank, e.g. "01".
    var rankPad: String { String(format: "%02d", rank) }
}

/// A seeded map on the Search / cover screen.
struct FeaturedIndex: Identifiable, Hashable {
    let id = UUID()
    let n: String
    let name: String
    let meta: String
    let tag: String
    let active: Bool
}

enum PlateData {
    /// The Spicy Rigatoni Index — #1 to #12.
    static let spicyRigatoni: [Spot] = [
        Spot(rank: 1,  name: "Carbone",    hood: "GREENWICH VILLAGE", dist: "0.4 MI", x: 45, y: 50,
             wait: "A reservation bloodsport", resy: "Essential",
             line: "The pinwheel one. The rank everyone else is chasing."),
        Spot(rank: 2,  name: "Rezdôra",    hood: "FLATIRON", dist: "0.9 MI", x: 57, y: 37,
             wait: "45 min at the bar", resy: "Strongly advised",
             line: "A Modena line cook’s precision. Not a milliliter of cream wasted."),
        Spot(rank: 3,  name: "Don Angie",  hood: "WEST VILLAGE", dist: "1.1 MI", x: 33, y: 58,
             wait: "Book two weeks out", resy: "Essential",
             line: "The lasagna gets the camera. The rigatoni gets the rank."),
        Spot(rank: 4,  name: "San Sabino", hood: "WEST VILLAGE", dist: "1.2 MI", x: 63, y: 46,
             wait: "Walk-ins after 9", resy: "Advised",
             line: "Seafood house that snuck a great vodka sauce onto the menu."),
        Spot(rank: 5,  name: "Lilia",      hood: "WILLIAMSBURG", dist: "3.8 MI", x: 20, y: 79,
             wait: "Camp out at open", resy: "Essential",
             line: "Missy Robbins doesn’t do vodka sauce halfway."),
        Spot(rank: 6,  name: "Misi",       hood: "WILLIAMSBURG", dist: "3.9 MI", x: 27, y: 86,
             wait: "Manageable early", resy: "Advised",
             line: "Lilia’s louder little sister. Garlicky, unbothered."),
        Spot(rank: 7,  name: "L’Artusi",   hood: "WEST VILLAGE", dist: "1.3 MI", x: 39, y: 50,
             wait: "Bar seats turn fast", resy: "Advised",
             line: "The West Village default that quietly over-delivers."),
        Spot(rank: 8,  name: "Torrisi",    hood: "NOLITA", dist: "1.4 MI", x: 50, y: 62,
             wait: "Long, but civilized", resy: "Essential",
             line: "Old-school red-sauce theater with a real chili kick."),
        Spot(rank: 9,  name: "Rubirosa",   hood: "NOLITA", dist: "1.5 MI", x: 54, y: 68,
             wait: "The line is real", resy: "Walk-in only",
             line: "Tourist line out front. Locals know it earns the wait."),
        Spot(rank: 10, name: "Popina",     hood: "CARROLL GARDENS", dist: "4.5 MI", x: 43, y: 78,
             wait: "Easy on weeknights", resy: "Advised",
             line: "Carroll Gardens sleeper. No fuss, all sauce."),
        Spot(rank: 11, name: "Faun",       hood: "PROSPECT HEIGHTS", dist: "5.1 MI", x: 70, y: 82,
             wait: "Rarely a wait", resy: "Advised",
             line: "Prospect Heights’ quiet flex. Worth the C train."),
        Spot(rank: 12, name: "Tanoreen",   hood: "BAY RIDGE", dist: "6.2 MI", x: 33, y: 93,
             wait: "Just show up", resy: "Optional",
             line: "A Bay Ridge detour, fully earned. The outlier pick."),
    ]

    static let featured: [FeaturedIndex] = [
        FeaturedIndex(n: "01", name: "The Spicy Rigatoni Index", meta: "12 SPOTS · MANHATTAN + BK",       tag: "THIS WEEK", active: true),
        FeaturedIndex(n: "02", name: "The Soup Dumpling Map",    meta: "12 SPOTS · FLUSHING + MANHATTAN", tag: "",          active: false),
        FeaturedIndex(n: "03", name: "The Smash Burger Ranking", meta: "12 SPOTS · FIVE BOROUGHS",        tag: "",          active: false),
        FeaturedIndex(n: "04", name: "The B.E.C. Atlas",         meta: "12 SPOTS · ALL CITY",             tag: "",          active: false),
    ]

    /// Constant across the Rigatoni index — every spot's order.
    static let theOrder = "Rigatoni alla vodka"
    static let indexTitle = "THE SPICY RIGATONI INDEX"
    static let dishName = "Spicy Rigatoni"
    static let dishSubhead = "12 SPOTS RANKED · MANHATTAN + BROOKLYN"
}
