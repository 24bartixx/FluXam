import SwiftUI
import OpenAI

struct Main: View {
    
    @State private var answer: String = "Loading..."
    private let chatService = ChatService()
    
    
    var body: some View {
        
        ZStack {
            Color.appBackground.ignoresSafeArea()
            
            TabView {
                Tab("Conversation", systemImage: "shared.with.you") {
                    ConversationView()
                }
                Tab("Images", systemImage: "photo.fill.on.rectangle.fill") {
                    BrowseImagesView()
                }
            }
            .accentColor(Color.appPrimary)
        }
        
    }

    func extractText(from response: ResponseObject) -> String? {
        return nil
    }
}

#Preview {
    Main()
}

