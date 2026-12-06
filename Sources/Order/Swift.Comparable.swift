#if Property
    public import Property

    extension Swift::Comparable where Self: ~Copyable {
        @_disfavoredOverload
        @inlinable
        public consuming func ordered() -> Property<Order, Self> { Property(consume self) }
    }
#endif
