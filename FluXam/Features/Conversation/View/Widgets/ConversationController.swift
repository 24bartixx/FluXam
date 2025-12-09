import SwiftUI

struct ConversationController: View {
    
    @ObservedObject var conversationViewModel: ConversationViewModel
    
    @State private var inputText: String = ""
    
    var body: some View {
        HStack(spacing: 8) {
                            
            TextField("Write message", text: $inputText)
                .textFieldStyle(.plain)
                .padding(.vertical, 10)
                .padding(.horizontal, 12)
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color.appBackground.opacity(0.9))
                                        .overlay(
                                                RoundedRectangle(cornerRadius: 12)
                                                    .stroke(Color.black, lineWidth: 1)
                                            )
                )
            
            Button(action: {
                conversationViewModel.sendMessage(text: inputText)
                
                Task {
                    await conversationViewModel.receiveMessageFromChatGPT(text: inputText)
                }
            }) {
                Image(systemName: inputText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ? "mic.fill" : "paperplane.fill")
                    .font(.headline)
                    .foregroundStyle(Color.appOnPrimary)
                    .frame(width: 24)
                    .padding(.vertical, 12)
                    .padding(.horizontal, 20)
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color.appPrimary)
                    )
            }
        }
        .padding(.horizontal)
        .padding(.vertical, 20)
        .frame(maxWidth: .infinity)
        .background(Color.appBackground)
    }
}
