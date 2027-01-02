import Order
import Order_Test_Support
import Testing

private struct Rank: Order.Orderable, Swift::Comparable {
    let value: Int

    static func < (lhs: Self, rhs: Self) -> Bool { lhs.value < rhs.value }
}

private struct Cycle: Order.Orderable, Swift::Comparable {
    let value: Int

    static func < (lhs: Self, rhs: Self) -> Bool { (rhs.value - lhs.value + 3) % 3 == 1 }
}

@Suite
struct `Order.Laws Tests` {
    @Test
    func `a total order satisfies the view law`() {
        #expect(Order.Laws.view([Rank(value: 2), Rank(value: 1), Rank(value: 2), Rank(value: 7)]))
        #expect(Order.Laws.view([1.0, .nan, -.infinity, 0.0]))
    }

    @Test
    func `an order that goes around breaks the view law`() {
        #expect(!Order.Laws.view([Cycle(value: 0), Cycle(value: 1), Cycle(value: 2)]))
    }
}
