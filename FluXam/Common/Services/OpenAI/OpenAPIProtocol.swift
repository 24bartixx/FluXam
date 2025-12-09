import OpenAI
import DotEnvy
import dotenv_tool

struct ChatService {
    let chatClient: OpenAIProtocol = OpenAI(apiToken: AppConfig.openAIToken)

    func fetchChatResponse() async  -> String? {
        do {
            let query = CreateModelResponseQuery(
                input: .textInput("Write a one-sentence bedtime story about a unicorn."),
                model: .gpt5
            )
            
            let response: ResponseObject = try await chatClient.responses.createResponse(query: query)
            
            let responseText: String? = response.output.compactMap { output in
                if case let .outputMessage(outputMessage) = output {
                    return outputMessage.content.compactMap { content in
                        if case let .OutputTextContent(textContent) = content {
                            return textContent.text
                        }
                        return nil
                    }.first
                }
                return nil
            }.first

            if let text = responseText {
                print(text)
            } else {
                print("No text content found.")
            }
            
            return responseText
        } catch {
            print("Error fetching response: \(error)")
            return nil
        }
    }
}
