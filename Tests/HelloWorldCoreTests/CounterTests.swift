import Testing
@testable import HelloWorldCore

@Suite("Counter")
struct CounterTests {
    @Test("Empieza en cero")
    func startsAtZero() {
        #expect(Counter().count == 0)
    }

    @Test("Un valor inicial negativo se limita a cero")
    func negativeStartIsClampedToZero() {
        #expect(Counter(count: -5).count == 0)
    }

    @Test("Incrementa")
    func increment() {
        var counter = Counter()
        counter.increment()
        counter.increment()
        #expect(counter.count == 2)
    }

    @Test("Decrementa sin bajar de cero")
    func decrementStopsAtZero() {
        var counter = Counter()
        counter.decrement()
        #expect(counter.count == 0)
    }

    @Test("Reinicia")
    func reset() {
        var counter = Counter(count: 5)
        counter.reset()
        #expect(counter.count == 0)
    }
}
