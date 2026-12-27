extension Order {

    public enum Comparison: Sendable, Hashable, CaseIterable {

        case less

        case equal

        case greater
    }
}

#if !hasFeature(Embedded)
    extension Order.Comparison: Swift::Codable {}
#endif

extension Order.Comparison {

    @inlinable
    public func then(_ other: Order.Comparison) -> Order.Comparison {
        switch self {
        case .equal: other
        case .less, .greater: self
        }
    }
}

extension Order.Comparison {

    @inlinable
    public init<T: Swift::Comparable & ~Copyable>(_ lhs: borrowing T, _ rhs: borrowing T) {
        if lhs < rhs {
            self = .less
        } else if lhs > rhs {
            self = .greater
        } else if lhs == rhs {
            self = .equal
        } else {
            self.init(unordered: lhs, rhs)
        }
    }

    @inlinable
    @inline(never)
    internal init<T: Swift::Comparable & ~Copyable>(unordered lhs: borrowing T, _ rhs: borrowing T) {
        switch (lhs == lhs, rhs == rhs) {
        case (true, false): self = .less
        case (false, true): self = .greater
        case (true, true), (false, false): self = .equal
        }
    }
}

extension Order.Comparison {

    @inlinable
    public var isLess: Bool { self == .less }

    @inlinable
    public var isEqual: Bool { self == .equal }

    @inlinable
    public var isGreater: Bool { self == .greater }
}

extension Order.Comparison {

    @inlinable
    public var reversed: Order.Comparison {
        switch self {
        case .less: .greater
        case .equal: .equal
        case .greater: .less
        }
    }
}
