import Foundation

struct Article: Codable, Identifiable {
    let id: UUID = UUID()
    let title: String
    let description: String?
    let url: String
    let urlToImage: String?
    let publishedAt: String
    
    enum CodingKeys: String, CodingKey {
        case title, description, url, urlToImage, publishedAt
    }
}

struct NewsResponse: Codable {
    let articles: [Article]
}
