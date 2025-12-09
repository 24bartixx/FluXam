import SwiftUI
import OpenAI

struct ConversationSection: View {
    
    @ObservedObject var conversationViewModel: ConversationViewModel
    
    var body: some View {
        NavigationView {
            List(conversationViewModel.messages) { message in
                MessageRow(message: message)
                    .listRowSeparator(.hidden)
                    .listRowBackground(Color.clear)
            }
            .listStyle(.plain)
            .scrollContentBackground(.hidden)
            .background(Color.appSurface)
        }
    }

}
