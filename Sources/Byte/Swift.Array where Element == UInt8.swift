extension Swift.Array where Element == UInt8 {

    /// The bit pattern of each byte, in order.
    ///
    /// The inverse of `[Byte](bitPatterns:)`: hand it to anything built from
    /// `UInt8` values, such as `Data([UInt8](bitPatterns: bytes))`.
    @inlinable
    public init(bitPatterns bytes: some Swift.Sequence<Byte>) {
        self = bytes.map(\.bitPattern)
    }
}

extension Swift.Sequence where Element == Byte {

    /// The bit pattern of each byte, in order, computed as it is read.
    @available(*, deprecated, message: "rewrite: lazy.map(\\.bitPattern)")
    @inlinable
    public var bitPatterns: Swift.LazyMapSequence<Self, UInt8> {
        lazy.map(\.bitPattern)
    }
}
