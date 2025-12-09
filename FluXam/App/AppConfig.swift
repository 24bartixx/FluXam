import Foundation

enum AppConfig {
    static var openAIToken: String {
        return Bundle.main.object(forInfoDictionaryKey: "OPEN_AI_TOKEN") as? String ?? ""
    }
}
