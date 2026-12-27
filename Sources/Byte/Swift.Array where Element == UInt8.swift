extension Swift.Array where Element == UInt8 {

    @inlinable
    public init(bitPatterns bytes: some Swift.Sequence<Byte>) {
        let contiguous = bytes.withContiguousStorageIfAvailable { bytes in
            unsafe [UInt8](unsafeUninitializedCapacity: bytes.count) { buffer, count in
                unsafe UnsafeMutableRawBufferPointer(buffer).copyMemory(from: UnsafeRawBufferPointer(bytes))
                count = bytes.count
            }
        }
        self = contiguous ?? bytes.map(\.bitPattern)
    }

    @inlinable
    public func matches(secret: Self) -> Bool {
        guard count == secret.count else { return false }
        var difference: UInt8 = 0
        for index in indices {
            difference |= self[index] ^ secret[index]
        }
        return difference == 0
    }
}
