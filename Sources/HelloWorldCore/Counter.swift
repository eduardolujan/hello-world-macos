public struct Counter: Equatable {
    public private(set) var count: Int

    public init(count: Int = 0) {
        self.count = max(0, count)
    }

    public mutating func increment() {
        count += 1
    }

    public mutating func decrement() {
        count = max(0, count - 1)
    }

    public mutating func reset() {
        count = 0
    }
}
