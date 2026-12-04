#if Collection
    public import Collection
#endif

extension Swift.String {

    @inlinable
    public init(
        decoding bytes: some Swift.Sequence<Byte>,
        as encoding: Swift.UTF8.Type
    ) {
        self.init(decoding: bytes.lazy.map { $0.bitPattern }, as: encoding)
    }

    @inlinable
    public init?(
        validating bytes: some Swift.Collection<Byte>,
        as encoding: Swift.UTF8.Type
    ) {
        self.init(validating: bytes.lazy.map { $0.bitPattern }, as: encoding)
    }
}

#if Collection
    extension Swift.String {

        /// The text that `bytes` encodes in UTF-8; an invalid sequence becomes U+FFFD.
        ///
        /// The inverse of `[Byte](utf8:)`, for a borrowing `Collection.Protocol` of bytes.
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
