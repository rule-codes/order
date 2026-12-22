public import Pair

extension Order {

    public enum Monotonicity: Sendable, Hashable, CaseIterable {

        case increasing

        case decreasing

        case constant
    }
}

extension Order.Monotonicity {

    @inlinable
    public var isIncreasing: Bool { self == .increasing }

    @inlinable
    public var isDecreasing: Bool { self == .decreasing }

    @inlinable
    public var isConstant: Bool { self == .constant }
}

extension Order.Monotonicity {

    public typealias Value<Payload: ~Copyable & ~Escapable> = Pair<Order.Monotonicity, Payload>
}

#if !hasFeature(Embedded)
    extension Order.Monotonicity: Swift::Codable {}
#endif
