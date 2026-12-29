# byte

Use this package when a value is an octet of data rather than a small number: wire formats, parsers and buffers that should not admit integer arithmetic by accident.

Class: atom.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/byte", branch: "main")`
- `.product(name: "Byte", package: "byte")`
- `.product(name: "Byte Test Support", package: "byte")`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Byte` (library)
- `Byte Test Support` (library)

## Traits

- `Ownership`
- `Collection`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Byte

- `Byte` (struct)
- `Byte.Borrowed` (typealias)
- `Byte.Underlying` (typealias)
