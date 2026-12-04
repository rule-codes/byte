import Byte
import Foundation
import Testing

enum `Foundation.Data+Byte Tests` {}

extension `Foundation.Data+Byte Tests` {
    @Suite
    struct `Data and bytes convert without loss` {

        @Test
        func `bytes become data octet for octet`() {
            let bytes: [Byte] = [Byte(bitPattern: 0x00), Byte(bitPattern: 0x7F), Byte(bitPattern: 0xFF)]

            #expect(Data([UInt8](bitPatterns: bytes)) == Data([0x00, 0x7F, 0xFF]))
        }

        @Test
        func `every bit pattern survives the round trip`() {
            let bytes = (UInt8.min...UInt8.max).map(Byte.init(bitPattern:))

            #expect([Byte](bitPatterns: Data([UInt8](bitPatterns: bytes))) == bytes)
        }

        @Test
        func `an empty array still means Foundation's own data`() {
            #expect(Data([]).isEmpty)
        }
    }
}
