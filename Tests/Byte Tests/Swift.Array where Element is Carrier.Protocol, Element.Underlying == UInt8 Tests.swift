import Byte
import Cardinal
import Testing

@Suite struct `Swift.Array where Element is Carrier.Protocol, Element.Underlying == UInt8 Tests` {
    struct Words: RandomNumberGenerator {
        var words: [UInt64]

        mutating func next() -> UInt64 { words.removeFirst() }
    }

    @Test(arguments: [0, 3, 8, 10, 16] as [UInt8])
    func `the bytes of a word come lowest first, and a last word may be cut`(_ count: UInt8) {
        var generator = Words(words: [0x0706_0504_0302_0100, 0x0F0E_0D0C_0B0A_0908])
        let bytes = [Byte].random(count: Cardinal(count), using: &generator)

        #expect(bytes.map(\.bitPattern) == Array(0..<count))
        #expect(generator.words.count == 2 - (Int(count) + 7) / 8)
    }

    @Test
    func `bit patterns are drawn as bytes are`() {
        var first = Words(words: [0x0706_0504_0302_0100])
        var second = first

        #expect([UInt8].random(count: 5, using: &first) == [Byte].random(count: 5, using: &second).map(\.bitPattern))
    }
}
