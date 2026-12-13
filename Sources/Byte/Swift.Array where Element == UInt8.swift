extension Swift.Array where Element == UInt8 {

    @inlinable
    public init(bitPatterns bytes: some Swift.Sequence<Byte>) {
        self = bytes.map(\.bitPattern)
    }
}
