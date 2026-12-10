import Byte
import Testing

extension `Byte Tests` {
    @Suite struct `A span of unsigned integers reads as bytes` {}
}

extension `Byte Tests`.`A span of unsigned integers reads as bytes` {
    @Test
    func `the bytes are the units, in order`() {
        let text = "Hé"
        let units = Array(text.utf8)
        let span = units.span
        let read: [UInt8] = span.bytes { bytes in
            var result: [UInt8] = []
            for index in bytes.indices { result.append(bytes[index].bitPattern) }
            return result
        }
        #expect(read == units)
    }

    @Test
    func `an empty span gives no bytes`() {
        let units: [UInt8] = []
        let span = units.span
        #expect(span.bytes { $0.count } == 0)
    }

    @Test
    func `a failure of the body is thrown on`() {
        struct Refusal: Swift.Error, Equatable {}
        let units: [UInt8] = [1]
        let span = units.span
        #expect(throws: Refusal()) {
            try span.bytes { (_: borrowing Span<Byte>) throws(Refusal) -> Int in throw Refusal() }
        }
    }
}
