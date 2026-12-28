extension Swift.RangeReplaceableCollection<Byte> {

    @inlinable
    public mutating func append(utf8 string: some Swift.StringProtocol) {
        append(bitPatterns: string.utf8)
    }

    @inlinable
    public mutating func append(bitPatterns: some Swift.Collection<UInt8>) {
        let contiguous: Void? = bitPatterns.withContiguousStorageIfAvailable { patterns in
            unsafe patterns.withMemoryRebound(to: Byte.self) { bytes in
                unsafe append(contentsOf: bytes)
            }
        }
        if contiguous == nil {
            for pattern in bitPatterns { append(Byte(bitPattern: pattern)) }
        }
    }
}
