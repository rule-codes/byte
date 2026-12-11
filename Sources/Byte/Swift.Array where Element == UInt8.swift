extension Swift.Array where Element == UInt8 {

    @inlinable
    public init(bitPatterns bytes: some Swift.Sequence<Byte>) {
        self = bytes.map(\.bitPattern)
    }
}

extension Swift.Sequence where Element == Byte {

    @available(*, deprecated, message: "rewrite: lazy.map(\\.bitPattern)")
    @inlinable
    public var bitPatterns: Swift.LazyMapSequence<Self, UInt8> {
        lazy.map(\.bitPattern)
    }
}
