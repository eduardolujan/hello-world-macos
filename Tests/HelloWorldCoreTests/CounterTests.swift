import Testing
@testable import HelloWorldCore

@Suite("Counter")
struct CounterTests {
    @Test("Starts at zero")
    func startsAtZero() {
        #expect(Counter().count == 0)
    }

    @Test("A negative initial value is clamped to zero")
    func negativeStartIsClampedToZero() {
        #expect(Counter(count: -5).count == 0)
    }

    @Test("Increments")
    func increment() {
        var counter = Counter()
        counter.increment()
        counter.increment()
        #expect(counter.count == 2)
    }

    @Test("Decrements without going below zero")
    func decrementStopsAtZero() {
        var counter = Counter()
        counter.decrement()
        #expect(counter.count == 0)
    }

    @Test("Resets")
    func reset() {
        var counter = Counter(count: 5)
        counter.reset()
        #expect(counter.count == 0)
    }
}
