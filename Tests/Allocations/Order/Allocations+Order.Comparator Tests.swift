#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Order
    import Testing

    extension Allocations {
        // WHY: never mutated after init; the count reads it so the call is not folded at compile time.
        nonisolated(unsafe) static let primary: Order.Comparator<Swift.Int> = .ascending
        // WHY: never mutated after init; the count reads it so the call is not folded at compile time.
        nonisolated(unsafe) static let secondary: Order.Comparator<Swift.Int> = .descending

        @Test
        func `Order.Comparator.then(_:) keeps both comparators in a closure`() {
            // CEILING: the new comparator's closure captures both comparisons, so its context is one heap box.
            Self.record("Order.Comparator.then(_:)", expected: 1) {
                Benchmark.consume(Self.primary.then(Self.secondary))
            }
        }
    }
#endif
