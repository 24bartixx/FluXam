import SwiftUI
import OpenAI

struct BrowseImagesView: View {
    
    @StateObject var describeImagesViewModel = DescribeImagesViewModel()
    
    var body: some View {
        ZStack {
            Color.appBackground.ignoresSafeArea()
            
            VStack {
                NavigationView {
                    VStack{
                        Text("Choose images set").font(.title2).padding()
                        List(describeImagesViewModel.imagesSets) { imageSet in
                            NavigationLink (destination: DescribeImagesView() ) {
                                Text(imageSet.title)
                                    .font(.title3)
                                    .padding()
                                    .frame(maxWidth: .infinity, alignment: .leading)
                            }
                        }
                        .listStyle(.plain)
                        .scrollContentBackground(.hidden)
                        .background(Color.appBackground)
                    }
                }
            }
        }
    }
    
}
