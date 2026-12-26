extension Swift.RangeReplaceableCollection<Byte> {

    @inlinable
    public mutating func append(utf8 string: some Swift.StringProtocol) {
        let contiguous: Void? = string.utf8.withContiguousStorageIfAvailable { units in
            unsafe units.withMemoryRebound(to: Byte.self) { bytes in
                unsafe append(contentsOf: bytes)
            }
        }
        if contiguous == nil {
            append(contentsOf: string.utf8.lazy.map(Byte.init(bitPattern:)))
        }
    }
}
