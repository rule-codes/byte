#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import Testing

    extension Allocations {
        @Test
        func `Swift.Array.init(utf8:) allocates the array it returns`() {
            Self.record("Swift.Array.init(utf8:)", expected: 1) {
                Benchmark.consume([Byte](utf8: "a"))
            }
        }

        @Test
        func `Swift.String.init(decoding:as:) copies contiguous bytes once, into the string`() {
            let bytes = [Byte](utf8: "a text too long for a small string")
            Self.record("Swift.String.init(decoding:as:)", expected: 1) {
                Benchmark.consume(String(decoding: bytes, as: UTF8.self))
            }
        }
    }
#endif
