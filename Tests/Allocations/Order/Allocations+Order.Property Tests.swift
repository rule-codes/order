#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Order
    import Testing

    extension Allocations {
        static let subject: Swift.Int = .init(CommandLine.argc)
        static let other: Swift.Int = subject + 1
        static let ascending: Order.Comparator<Swift.Int> = .ascending

        @Test
        func `Order.Orderable.order compares in place without allocating`() {
            Self.record("Order.Orderable.order", expected: 0) {
                var subject = Self.subject
                Benchmark.consume(subject.order.isBefore(Self.other))
            }
        }

        @Test
        func `Property.Inout order predicates compare in place without allocating`() {
            Self.record("Property::Property.Inout.isBefore(_:)", expected: 0) {
                var subject = Self.subject
                Benchmark.consume(subject.order.isBefore(Self.other))
            }
            Self.record("Property::Property.Inout.isAfter(_:)", expected: 0) {
                var subject = Self.subject
                Benchmark.consume(subject.order.isAfter(Self.other))
            }
            Self.record("Property::Property.Inout.isEquivalent(to:)", expected: 0) {
                var subject = Self.subject
                Benchmark.consume(subject.order.isEquivalent(to: Self.other))
            }
            Self.record("Property::Property.Inout.isBefore(_:by:)", expected: 0) {
                var subject = Self.subject
                Benchmark.consume(subject.order.isBefore(Self.other, by: Self.ascending))
            }
            Self.record("Property::Property.Inout.isAfter(_:by:)", expected: 0) {
                var subject = Self.subject
                Benchmark.consume(subject.order.isAfter(Self.other, by: Self.ascending))
            }
            Self.record("Property::Property.Inout.isEquivalent(to:by:)", expected: 0) {
                var subject = Self.subject
                Benchmark.consume(subject.order.isEquivalent(to: Self.other, by: Self.ascending))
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
