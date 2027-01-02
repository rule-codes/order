public import Order

extension Order {
    public enum Laws {}
}

extension Order.Laws {
    public static func view<Value: Order.Orderable & Swift::Comparable & SendableMetatype>(_ values: [Value]) -> Bool {
        values.allSatisfy { first in
            values.allSatisfy { second in
                var left = first
                var right = second
                let before = left.order.isBefore(second)
                let states = [before, left.order.isEquivalent(to: second), left.order.isAfter(second)]
                guard states.count(where: { $0 }) == 1, before == right.order.isAfter(first) else { return false }
                return values.allSatisfy { third in
                    left.order.isAfter(second) || right.order.isAfter(third) || !left.order.isAfter(third)
                }
            }
        }
    }
}
