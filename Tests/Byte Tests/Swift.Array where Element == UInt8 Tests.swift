import Byte
import Testing

@Suite struct `Swift.Array where Element == UInt8 Tests` {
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
        #expect(bytes.matches(secret: secret) == expected)
    }
}
