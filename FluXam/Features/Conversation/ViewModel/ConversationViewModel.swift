import SwiftUI

class ConversationViewModel: ObservableObject {
    
    @Published var messages: [Message] = [
        .init(text: "Hej, co tam? 😄", didUserSent: false),
        .init(text: "Spoko, właśnie robię widok rozmowy w SwiftUI 💻", didUserSent: true),
        .init(text: "Nice, pokaż kod", didUserSent: false),
        .init(text: "Już leci 👇", didUserSent: true),
        .init(text: "Hej, co tam? 😄", didUserSent: false),
        .init(text: "Spoko, właśnie robię widok rozmowy w SwiftUI 💻", didUserSent: true),
        .init(text: "Nice, pokaż kod", didUserSent: false),
        .init(text: "Już leci 👇", didUserSent: true),
    ]
    
    private var chatService = ChatService()
    
    func addMessage(_ message: Message) {
        messages.append(message)
    }
    
    func sendMessage(text: String) {
        let newMessage = Message(text: text, didUserSent: true)
        addMessage(newMessage)
    }
    
    

    func receiveMessageFromChatGPT(text: String) async {
        if let responseText = await chatService.fetchChatResponse() {
            let chatGPTMessage = Message(text: responseText, didUserSent: false)
            print("response: \(chatGPTMessage)")
            addMessage(chatGPTMessage)
        } else {
            print("No response text found from ChatGPT.")
        }
    }
    
}
