extension Swift.Array where Element == Byte {

    @inlinable
    public init(utf8 string: String) {
        self = string.utf8.map(Byte.init(bitPattern:))
    }
}

extension Swift.Array where Element == Byte {

    @inlinable
    public init<BitPatterns>(bitPatterns: BitPatterns)
    where BitPatterns: Swift.Collection<UInt8> {
        let contiguous = bitPatterns.withContiguousStorageIfAvailable { patterns in
            unsafe [Byte](unsafeUninitializedCapacity: patterns.count) { buffer, count in
                unsafe UnsafeMutableRawBufferPointer(buffer).copyMemory(from: UnsafeRawBufferPointer(patterns))
                count = patterns.count
            }
        }
        self = contiguous ?? bitPatterns.map(Byte.init(bitPattern:))
    }
}
