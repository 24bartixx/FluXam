import Foundation

struct Message: Identifiable {
    let id = UUID()
    var text: String
    var didUserSent: Bool
}
