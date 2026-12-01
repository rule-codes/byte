extension Swift.Sequence where Element == Byte {

    /// The bit pattern of each byte, in order, computed as it is read.
    ///
    /// The inverse of `[Byte](bitPatterns:)`: hand it to anything built from
    /// `UInt8` values, such as `Data(bytes.bitPatterns)`.
    @inlinable
    public var bitPatterns: Swift.LazyMapSequence<Self, UInt8> {
        lazy.map(\.bitPattern)
    }
}
