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
        func `Swift.Array.random(count:using:) allocates the array it returns`() {
            var generator = SystemRandomNumberGenerator()
            Self.record("Swift.Array.random(count:using:)", expected: 1) {
                Benchmark.consume([Byte].random(count: 32, using: &generator))
            }
        }

        @Test
        func `Swift.Array.init(bitPatterns:) of bytes allocates the array it returns`() {
            let bytes = [Byte](utf8: "a")
            Self.record("Swift.Array.init(bitPatterns: some Swift.Sequence<Byte>)", expected: 1) {
                Benchmark.consume([UInt8](bitPatterns: bytes))
            }
        }

        @Test
        func `Swift.Array.init(bitPatterns:) of bit patterns allocates the array it returns`() {
            let patterns: [UInt8] = [1]
            Self.record("Swift.Array.init(bitPatterns: BitPatterns)", expected: 1) {
                Benchmark.consume([Byte](bitPatterns: patterns))
            }
        }

        @Test
        func `Swift.RangeReplaceableCollection.append(bitPatterns:) allocates the array that grows`() {
            let patterns: [UInt8] = [1]
            Self.record("Swift.RangeReplaceableCollection.append(bitPatterns:)", expected: 1) {
                var bytes: [Byte] = []
                bytes.append(bitPatterns: patterns)
                Benchmark.consume(bytes)
            }
        }

        @Test
        func `Byte.subscript(_:) reads and writes a bit in place`() {
            var byte = Byte(bitPattern: 0)
            Self.record("Byte.subscript(_:)", expected: 0) {
                byte[0] = byte[7]
                Benchmark.consume(byte)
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
