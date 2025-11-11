import Foundation

struct FDCFood: Codable, Identifiable { let id: Int; let description: String; let brandOwner: String?; let labelNutrients: LabelNutrients? }
struct LabelNutrients: Codable { let calories: Quantity?; let protein: Quantity?; let fat: Quantity?; let carbohydrates: Quantity? }
struct Quantity: Codable { let value: Double }

final class FDCService {
    static let shared = FDCService(); private init() {}
    private let session = URLSession.shared
    private let apiKey = "YOUR_FDC_API_KEY" // TODO: secure via config/secrets

    func search(byBarcode upc: String) async throws -> FDCFood? {
        guard var comps = URLComponents(string: "https://api.nal.usda.gov/fdc/v1/foods/search") else { return nil }
        comps.queryItems = [.init(name: "query", value: upc), .init(name: "pageSize", value: "1"), .init(name: "api_key", value: apiKey)]
        let (data, _) = try await session.data(from: comps.url!)
        let root = try JSONDecoder().decode(SearchResponse.self, from: data)
        return root.foods.first
    }

    func search(byText text: String) async throws -> [FDCFood] {
        guard var comps = URLComponents(string: "https://api.nal.usda.gov/fdc/v1/foods/search") else { return [] }
        comps.queryItems = [.init(name: "query", value: text), .init(name: "pageSize", value: "10"), .init(name: "api_key", value: apiKey)]
        let (data, _) = try await session.data(from: comps.url!)
        let root = try JSONDecoder().decode(SearchResponse.self, from: data)
        return root.foods
    }

    private struct SearchResponse: Codable { let foods: [FDCFood] }
}
