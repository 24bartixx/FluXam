import SwiftUI

struct DescribeImagesView: View {
    
    @State private var isFullScreen = false
    @State private var selectedImage: String? = nil
    
    var body: some View {
        
        ZStack {
            Color.appBackground.ignoresSafeArea()
            
            VStack {
                HStack {
                    Image("Work1")
                        .resizable()
                        .scaledToFit()
                        .onTapGesture {
                            selectedImage = "Work1"
                            isFullScreen.toggle()
                        }
                    
                    Image("Work1")
                        .resizable()
                        .scaledToFit()
                        .onTapGesture {
                            selectedImage = "Work1"
                            isFullScreen.toggle()
                        }
                    
                    Image("Work1")
                        .resizable()
                        .scaledToFit()
                        .onTapGesture {
                            selectedImage = "Work1"
                            isFullScreen.toggle()
                        }
                }
                .padding(.top, 200)
                .padding(.horizontal, 12)
                
                Text("Click on image to look at it")
                
                Spacer()
                
                VStack {
                    Text("Question 1")
                        .contentMargins(.bottom, 12)
                    Text("Question 2")
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, 24)
                .padding(.vertical, 24)
                .background(Color.appSurface)
                
                Spacer()
                
                HStack {
                    Text("90 seconds")
                    
                    Spacer()
                    
                    Button(action: {
                        // TODO
                    }) {
                        Image(systemName: "mic.fill")
                            .font(.headline)
                            .foregroundStyle(Color.appOnPrimary)
                            .frame(width: 24)
                            .padding(.vertical, 12)
                            .padding(.horizontal, 20)
                            .contentMargins(.bottom, 32)
                            .background(
                                RoundedRectangle(cornerRadius: 12)
                                    .fill(Color.appPrimary)
                            )
                    }
                }
                .padding(.horizontal, 16)
                .padding(.bottom, 24)
            }
            
//            https://github.com/ergunemr/EEZoomableImageView
            if isFullScreen, let selectedImage = selectedImage {
                Color.black.opacity(0.6).edgesIgnoringSafeArea(.all)
                    .onTapGesture {
                        isFullScreen = false
                    }
                
                ZStack {
                    VStack {
                        Image(selectedImage)
                            .resizable()
                            .scaledToFit()
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                            
                        Spacer()
                    }
                    .edgesIgnoringSafeArea(.all)
                }
                .onTapGesture {
                    isFullScreen = false
                }
            }
                
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
    }
}
