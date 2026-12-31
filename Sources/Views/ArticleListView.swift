import SwiftUI

struct ArticleListView: View {
    @State private var viewModel = NewsViewModel()
    
    var body: some View {
        NavigationStack {
            List(viewModel.articles) { article in
                VStack(alignment: .leading, spacing: 8) {
                    if let urlString = article.urlToImage, let url = URL(string: urlString) {
                        AsyncImage(url: url) { image in
                            image.resizable()
                                .aspectRatio(contentMode: .fill)
                        } placeholder: {
                            Color.gray.opacity(0.3)
                        }
                        .frame(height: 200)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                    }
                    
                    Text(article.title)
                        .font(.headline)
                    
                    if let desc = article.description {
                        Text(desc)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                            .lineLimit(2)
                    }
                }
                .padding(.vertical, 8)
            }
            .navigationTitle("TechPulse")
            .overlay {
                if viewModel.isLoading {
                    ProgressView()
                } else if let error = viewModel.errorMessage {
                    ContentUnavailableView("Error", systemImage: "exclamationmark.triangle", description: Text(error))
                }
            }
            .task {
                await viewModel.loadHeadlines()
            }
            .refreshable {
                await viewModel.loadHeadlines()
            }
        }
    }
}
