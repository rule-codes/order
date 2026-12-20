#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Order
    import Testing

    extension Allocations {
        // WHY: never mutated after init; the count reads it so the call is not folded at compile time.
        nonisolated(unsafe) static var subject: Swift.Int = 1
        // WHY: never mutated after init; the count reads it so the call is not folded at compile time.
        nonisolated(unsafe) static var other: Swift.Int = 2
        // WHY: never mutated after init; the count reads it so the call is not folded at compile time.
        nonisolated(unsafe) static let ascending: Order.Comparator<Swift.Int> = .ascending

        @Test
        func `Order.Orderable.order compares in place without allocating`() {
            Self.record("Order.Orderable.order", expected: 0) {
                Benchmark.consume(Self.subject.order.isBefore(Self.other))
            }
        }

        @Test
        func `Property.Inout order predicates compare in place without allocating`() {
            Self.record("Property::Property.Inout.isBefore(_:)", expected: 0) {
                Benchmark.consume(Self.subject.order.isBefore(Self.other))
            }
            Self.record("Property::Property.Inout.isAfter(_:)", expected: 0) {
                Benchmark.consume(Self.subject.order.isAfter(Self.other))
            }
            Self.record("Property::Property.Inout.isEquivalent(to:)", expected: 0) {
                Benchmark.consume(Self.subject.order.isEquivalent(to: Self.other))
            }
            Self.record("Property::Property.Inout.isBefore(_:by:)", expected: 0) {
                Benchmark.consume(Self.subject.order.isBefore(Self.other, by: Self.ascending))
            }
            Self.record("Property::Property.Inout.isAfter(_:by:)", expected: 0) {
                Benchmark.consume(Self.subject.order.isAfter(Self.other, by: Self.ascending))
            }
            Self.record("Property::Property.Inout.isEquivalent(to:by:)", expected: 0) {
                Benchmark.consume(Self.subject.order.isEquivalent(to: Self.other, by: Self.ascending))
            }
        }

        @Test
        func `Property order predicates compare a wrapped value without allocating`() {
            Self.record("Property.isBefore(_:)", expected: 0) {
                Benchmark.consume(Self.subject.ordered().isBefore(Self.other))
            }
            Self.record("Property.isAfter(_:)", expected: 0) {
                Benchmark.consume(Self.subject.ordered().isAfter(Self.other))
            }
            Self.record("Property.isEquivalent(to:)", expected: 0) {
                Benchmark.consume(Self.subject.ordered().isEquivalent(to: Self.other))
            }
            Self.record("Property.isBefore(_:by:)", expected: 0) {
                Benchmark.consume(Self.subject.ordered().isBefore(Self.other, by: Self.ascending))
            }
            Self.record("Property.isAfter(_:by:)", expected: 0) {
                Benchmark.consume(Self.subject.ordered().isAfter(Self.other, by: Self.ascending))
            }
            Self.record("Property.isEquivalent(to:by:)", expected: 0) {
                Benchmark.consume(Self.subject.ordered().isEquivalent(to: Self.other, by: Self.ascending))
            }
        }
    }
#endif
