import Foundation

protocol NewsServiceProtocol: Sendable {
    func fetchTopHeadlines() async throws -> [Article]
}

enum NetworkError: Error {
    case invalidURL
    case invalidResponse
    case decodingError
}

actor NewsService: NewsServiceProtocol {
    private let apiKey = "YOUR_API_KEY_HERE" // Ideally injected or stored securely
    private let baseURL = "https://newsapi.org/v2"
    
    func fetchTopHeadlines() async throws -> [Article] {
        guard let url = URL(string: "\(baseURL)/top-headlines?country=us&apiKey=\(apiKey)") else {
            throw NetworkError.invalidURL
        }
        
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 200 else {
            throw NetworkError.invalidResponse
        }
        
        do {
            let newsResponse = try JSONDecoder().decode(NewsResponse.self, from: data)
            return newsResponse.articles
        } catch {
            throw NetworkError.decodingError
        }
    }
}
