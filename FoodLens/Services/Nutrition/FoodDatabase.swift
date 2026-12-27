import Foundation

final class FoodDatabase {
    static let shared = FoodDatabase()

    private(set) var items: [FoodItem] = []
    private var byID: [String: FoodItem] = [:]
    private var aliasIndex: [String: String] = [:]

    private init() {
        load()
    }

    private func load() {
        guard let url = Bundle.main.url(forResource: "foods", withExtension: "json"),
              let data = try? Data(contentsOf: url),
              let decoded = try? JSONDecoder().decode([FoodItem].self, from: data)
        else {
            items = []
            return
        }
        items = decoded
        byID = Dictionary(uniqueKeysWithValues: decoded.map { ($0.id, $0) })
        for item in decoded {
            aliasIndex[normalize(item.name)] = item.id
            for alias in item.aliases {
                aliasIndex[normalize(alias)] = item.id
            }
            aliasIndex[normalize(item.id)] = item.id
        }
    }

    func item(id: String) -> FoodItem? {
        byID[id]
    }

    func search(name: String) -> FoodItem? {
        guard let id = aliasIndex[normalize(name)] else { return nil }
        return byID[id]
    }

    private func normalize(_ text: String) -> String {
        text.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
    }
}
