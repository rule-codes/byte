import Byte
import Byte_Test_Support
import Testing

enum `Swift.Array+Every Tests` {}

extension `Swift.Array+Every Tests` {
    @Suite
    struct `The fixture of every byte holds each value once` {

        @Test
        func `it holds 256 bytes`() {
            #expect([Byte].every.count == 256)
        }

        @Test
        func `it runs from the lowest bit pattern to the highest`() {
            #expect([Byte].every.first == Byte(bitPattern: 0x00))
            #expect([Byte].every.last == Byte(bitPattern: 0xFF))
        }

        @Test
        func `each byte stands at the position of its bit pattern`() {
            #expect([Byte].every == [Byte](bitPatterns: Swift.Array(UInt8.min...UInt8.max)))
        }
    }
}
