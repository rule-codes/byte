import Byte
import Testing

@Suite struct `Swift.Collection Tests` {
    @Test(
        arguments: [
            ([], [], true),
            ([1, 2, 3], [1, 2, 3], true),
            ([1, 2, 3], [1, 2, 4], false),
            ([0, 2, 3], [1, 2, 3], false),
            ([1, 2], [1, 2, 3], false),
            ([1, 2, 3], [], false),
        ] as [([UInt8], [UInt8], Bool)]
    )
    func `bytes match a secret only where both hold the same`(_ bytes: [UInt8], _ secret: [UInt8], _ expected: Bool) {
        #expect([Byte](bitPatterns: bytes).matches(secret: [Byte](bitPatterns: secret)) == expected)
    }

    @Test
    func `a part of a buffer matches a secret held in another collection`() {
        let bytes = [Byte](bitPatterns: [9, 1, 2, 9])
        #expect(bytes[1...2].matches(secret: ContiguousArray([Byte](bitPatterns: [1, 2]))))
        #expect(!bytes[1...2].matches(secret: bytes[2...3]))
    }

    @Test(arguments: 0..<32)
    func `a difference in any one bit of any byte is seen`(_ index: Int) {
        let secret = [Byte](repeating: Byte(bitPattern: 0xA5), count: 32)
        for bit in 0..<8 {
            var bytes = secret
            bytes[index] = Byte(bitPattern: 0xA5 ^ 1 << bit)
            #expect(!bytes.matches(secret: secret))
        }
    }
}
