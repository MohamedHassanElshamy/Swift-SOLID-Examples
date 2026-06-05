import Foundation

protocol ProductFetching {
    func fetchProducts() async throws -> [String]
}

final class APIClient: ProductFetching {
    func fetchProducts() async throws -> [String] {
        ["iPhone", "iPad", "MacBook"]
    }
}

final class MockProductFetcher: ProductFetching {
    func fetchProducts() async throws -> [String] {
        ["Mock Product 1", "Mock Product 2"]
    }
}

final class ProductsViewModel {
    private let productFetcher: ProductFetching

    init(productFetcher: ProductFetching) {
        self.productFetcher = productFetcher
    }

    func loadProducts() async throws -> [String] {
        try await productFetcher.fetchProducts()
    }
}

func runDependencyInversionExample() async {
    print("=== Dependency Inversion Principle ===")
    let liveViewModel = ProductsViewModel(productFetcher: APIClient())
    if let products = try? await liveViewModel.loadProducts() {
        print("Live products: \(products)")
    }

    let mockViewModel = ProductsViewModel(productFetcher: MockProductFetcher())
    if let products = try? await mockViewModel.loadProducts() {
        print("Mock products: \(products)")
    }
    print()
}
