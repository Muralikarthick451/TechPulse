import Foundation
import Observation

@Observable
@MainActor
class NewsViewModel {
    private(set) var articles: [Article] = []
    private(set) var isLoading = false
    private(set) var errorMessage: String?
    
    private let newsService: NewsServiceProtocol
    
    init(newsService: NewsServiceProtocol = NewsService()) {
        self.newsService = newsService
    }
    
    func loadHeadlines() async {
        isLoading = true
        errorMessage = nil
        
        do {
            articles = try await newsService.fetchTopHeadlines()
        } catch {
            errorMessage = "Failed to load news: \(error.localizedDescription)"
        }
        
        isLoading = false
    }
}
