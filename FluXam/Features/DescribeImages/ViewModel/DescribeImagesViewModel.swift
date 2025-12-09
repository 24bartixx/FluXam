import SwiftUI

class DescribeImagesViewModel: ObservableObject {
    @Published var imagesSets: [ImagesSet] = [
        .init(title: "Shopping"),
        .init(title: "Camping"),
        .init(title: "Eating"),
        .init(title: "Sport"),
        .init(title: "Cloting"),
        .init(title: "Climate"),
        .init(title: "Work"),
    ]
}
