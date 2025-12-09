import SwiftUI

struct MessageRow: View {
    
    let message: Message
    
    var body: some View {
        
        HStack {
            if message.didUserSent {
                Spacer()
                Text(message.text)
                    .padding(10)
                    .background(Color.appPrimary.opacity(0.9))
                    .foregroundColor(.white)
                    .cornerRadius(16)
                    .frame(maxWidth: 260, alignment: .trailing)
            } else {
                Text(message.text)
                    .padding(10)
                    .background(Color.gray.opacity(0.3))
                    .foregroundColor(.primary)
                    .cornerRadius(16)
                    .frame(maxWidth: 260, alignment: .leading)
                Spacer()
            }
        }
        .padding(.vertical, 4)
    }
}
