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
