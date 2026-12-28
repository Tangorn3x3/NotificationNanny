/// Banners the user closed or that timed out, by identifier.
/// Kept while macOS folds banners into a stack or recreates their window: AX then lists only the
/// top card or nothing at all, and forgetting the rest would show the whole pile again.
struct HiddenBanners {
    private var ids: Set<String> = []
    private var order: [String] = []
    private let limit: Int

    init(limit: Int = 5000) { self.limit = limit }

    func contains(_ id: String) -> Bool { ids.contains(id) }

    mutating func insert(_ id: String) {
        guard ids.insert(id).inserted else { return }
        order.append(id)
        if order.count > limit { ids.remove(order.removeFirst()) }
    }
}
