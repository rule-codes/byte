import Byte
import Testing

enum `Swift.RangeReplaceableCollection+Byte Tests` {}

extension `Swift.RangeReplaceableCollection+Byte Tests` {
    @Suite
    struct `Appending a text appends its UTF-8 bytes` {

        @Test
        func `the bytes follow what the buffer already holds`() {
            var buffer = [Byte](utf8: "Hi")

            buffer.append(utf8: " there")

            #expect(String(decoding: buffer, as: UTF8.self) == "Hi there")
        }

        @Test
        func `an empty text appends nothing`() {
            var buffer = [Byte](utf8: "abc")

            buffer.append(utf8: "")

            #expect(buffer == [Byte](utf8: "abc"))
        }

        @Test
        func `every scalar width keeps its bytes`() {
            var buffer: [Byte] = []

            buffer.append(utf8: "a\u{E9}\u{20AC}\u{1F600}")

            #expect(buffer.map(\.bitPattern) == Array("a\u{E9}\u{20AC}\u{1F600}".utf8))
        }

        @Test
        func `a part of a text appends only that part`() {
            var buffer: [Byte] = []

            buffer.append(utf8: "element vertex 3".dropFirst(8).prefix(6))

            #expect(String(decoding: buffer, as: UTF8.self) == "vertex")
        }

        @Test
        func `a contiguous array takes the bytes too`() {
            var buffer: ContiguousArray<Byte> = []

            buffer.append(utf8: "Test")

            #expect([Byte](buffer) == [Byte](utf8: "Test"))
        }
    }
}

extension `Swift.RangeReplaceableCollection+Byte Tests` {
    @Suite
    struct `Appending bit patterns appends a byte for each` {

        @Test
        func `the bytes follow what the buffer already holds`() {
            var buffer = [Byte](utf8: "Hi")

            buffer.append(bitPatterns: [0, 127, 255])

            #expect(buffer.map(\.bitPattern) == [72, 105, 0, 127, 255])
        }

        @Test
        func `patterns that do not lie in one block keep their order`() {
            var buffer = [Byte](utf8: "Hi")

            buffer.append(bitPatterns: [3, 2, 1].lazy.map { (pattern: UInt8) in pattern * 2 })

            #expect(buffer.map(\.bitPattern) == [72, 105, 6, 4, 2])
        }

        @Test
        func `the memory of other values appends its bytes`() {
            var buffer: [Byte] = []

            let words: [UInt16] = [UInt16(littleEndian: 0x0201), UInt16(littleEndian: 0x0403)]
            words.withUnsafeBytes { memory in unsafe buffer.append(bitPatterns: memory) }

            #expect(buffer.map(\.bitPattern) == [1, 2, 3, 4])
        }

        @Test
        func `no patterns append nothing`() {
            var buffer = [Byte](utf8: "abc")

            buffer.append(bitPatterns: [])

            #expect(buffer == [Byte](utf8: "abc"))
        }
    }
}
