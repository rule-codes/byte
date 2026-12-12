#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import Testing

    extension Allocations {
        @Test
        func `Swift.Array.init(utf8:) allocates the array it returns`() {
            Self.record("Swift.Array.init(utf8:)", expected: 1) {
                Benchmark.consume(Swift.Array<Byte>(utf8: "a"))
            }
        }
    }
#endif
