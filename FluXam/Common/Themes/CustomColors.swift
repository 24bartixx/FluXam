import SwiftUI

extension Color {
    static let appPrimary        = Color("GreenDark")
    static let appPrimaryVariant = Color("Green")
    static let appOnPrimary      = Color("White")
    static let appBackground        = Color("White")
    
    static var appSurface: LinearGradient {
        LinearGradient(
            gradient: Gradient(colors: [Color("LightBgStart"), Color("LightBgEnd")]),
            startPoint: .topTrailing,
            endPoint: .bottomLeading
        )
    }
}
