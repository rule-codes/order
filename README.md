# order

Use this package when you need a total order as a value: to sort or rank by a key, break ties with a second key, flip a direction, or compare ~Copyable values by borrowing them.

Class: atom.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/order", branch: "main")`
- `.product(name: "Order", package: "order")`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Order` (library)

## Traits

- `Property`
- `Finite`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Order

- `Order` (enum)
- `Order.Comparator` (struct)
- `Order.Comparator.Partial` (struct)
- `Order.Comparison` (enum)
- `Order.Direction` (enum)
- `Order.Monotonicity` (enum)
- `Order.Monotonicity.Value` (typealias)
- `Order.Orderable` (protocol)
