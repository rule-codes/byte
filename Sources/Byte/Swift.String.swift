#if Collection
    public import Collection
#endif

extension Swift.String {

    @inlinable
    public init(
        decoding bytes: some Swift.Sequence<Byte>,
        as encoding: Swift.UTF8.Type
    ) {
        let contiguous = bytes.withContiguousStorageIfAvailable { unsafe Self(decoding: UnsafeRawBufferPointer($0), as: encoding) }
        self = contiguous ?? Self(decoding: bytes.lazy.map { $0.bitPattern }, as: encoding)
    }

    @inlinable
    public init?(
        validating bytes: some Swift.Collection<Byte>,
        as encoding: Swift.UTF8.Type
    ) {
        let contiguous = bytes.withContiguousStorageIfAvailable { patterns in
            unsafe patterns.withMemoryRebound(to: UInt8.self) { unsafe Self(validating: $0, as: encoding) }
        }
        if let validated = contiguous {
            guard let validated else { return nil }
            self = validated
        } else {
            self.init(validating: bytes.lazy.map { $0.bitPattern }, as: encoding)
        }
    }
}

#if Collection
    extension Swift.String {

        @inlinable
        public init<Bytes: Collection.`Protocol` & ~Copyable>(utf8 bytes: borrowing Bytes)
        where Bytes.Element == Byte {
            var units: [UInt8] = []
            var position = bytes.startIndex
            while position != bytes.endIndex {
                units.append(bytes[position].bitPattern)
                position = bytes.index(after: position)
            }
            self.init(decoding: units, as: Swift.UTF8.self)
        }
    }
#endif
