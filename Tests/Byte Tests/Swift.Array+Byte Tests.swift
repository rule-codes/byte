import Byte
import Testing

enum `Swift.Array+Byte Tests` {}

extension `Swift.Array+Byte Tests` {
    @Suite
    struct `Byte arrays built from UTF8 strings preserve their contents` {

        @Test
        func `a string gives its UTF-8 bytes`() {
            let bytes = [Byte](utf8: "OK")

            #expect(bytes == [Byte(bitPattern: 0x4F), Byte(bitPattern: 0x4B)])
        }

        @Test
        func `an empty string gives an empty array`() {
            let bytes = [Byte](utf8: "")

            #expect(bytes.isEmpty)
        }

        @Test
        func `a string round-trips through the UTF-8 decoding initialiser`() {
            let bytes = [Byte](utf8: "GET / HTTP/1.1")

            #expect(String(decoding: bytes, as: UTF8.self) == "GET / HTTP/1.1")
        }
    }
}

extension `Swift.Array+Byte Tests` {
    @Suite
    struct `Byte arrays built from bit patterns keep every byte` {

        @Test
        func `contiguous bit patterns become the same bytes`() {
            let bytes = [Byte](bitPatterns: [0x4F, 0x4B] as [UInt8])

            #expect(bytes == [Byte(bitPattern: 0x4F), Byte(bitPattern: 0x4B)])
        }

        @Test
        func `non-contiguous bit patterns become the same bytes`() {
            let bytes = [Byte](bitPatterns: (0x41 as UInt8)...0x43)

            #expect(bytes == [Byte(bitPattern: 0x41), Byte(bitPattern: 0x42), Byte(bitPattern: 0x43)])
        }

        @Test
        func `contiguous bytes, a slice included, become the same bit patterns`() {
            let bytes = [Byte](bitPatterns: [0x4F, 0x4B, 0x21] as [UInt8])

            #expect([UInt8](bitPatterns: bytes) == [0x4F, 0x4B, 0x21])
            #expect([UInt8](bitPatterns: bytes.dropFirst()) == [0x4B, 0x21])
        }

        @Test
        func `non-contiguous bytes become the same bit patterns`() {
            let bytes = [Byte](bitPatterns: [0x41, 0x42, 0x43] as [UInt8])

            #expect([UInt8](bitPatterns: bytes.lazy.filter { $0.bitPattern != 0x42 }) == [0x41, 0x43])
        }

        @Test
        func `no bytes become no bit patterns`() {
            #expect([UInt8](bitPatterns: [Byte]()).isEmpty)
        }
    }
}
