import SwiftUI
import OpenAI

struct ConversationView: View {
    
    @StateObject var conversationViewModel = ConversationViewModel()
    
    var body: some View {
        ZStack {
            Color.appBackground.ignoresSafeArea()
            
            VStack {
                Spacer()
                
                ConversationSection(conversationViewModel: conversationViewModel)
                ConversationController(conversationViewModel: conversationViewModel)

                            
            }.frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        }
    }
}

#Preview {
    ConversationView()
}
