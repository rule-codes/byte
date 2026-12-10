extension Swift.Span where Element == UInt8 {

    @inlinable
    public func bytes<Result, Failure: Swift.Error>(
        _ body: (borrowing Swift.Span<Byte>) throws(Failure) -> Result
    ) throws(Failure) -> Result {
        try withUnsafeBufferPointer { (units: UnsafeBufferPointer<UInt8>) throws(Failure) -> Result in
            try unsafe units.withMemoryRebound(to: Byte.self) { (bytes: UnsafeBufferPointer<Byte>) throws(Failure) -> Result in
                try body(unsafe bytes.span)
            }
        }
    }
}
