public import Property

extension Order {

    public protocol Orderable: ~Copyable {}
}

extension Order.Orderable where Self: ~Copyable {

    public var order: Property::Property<Order, Self>.Inout {
        mutating _read {
            yield Property::Property<Order, Self>.Inout(&self)
        }
    }
}

#if Property
    extension Order.Orderable where Self: ~Copyable {
        @inlinable
        public consuming func ordered() -> Property<Order, Self> { Property(consume self) }
    }
#endif
