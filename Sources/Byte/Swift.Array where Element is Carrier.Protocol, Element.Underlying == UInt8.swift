public import Cardinal
public import Carrier

extension Swift.Array where Element: Carrier.`Protocol`, Element.Underlying == UInt8 {

    @inlinable
    public static func random(count: Cardinal, using generator: inout some RandomNumberGenerator) -> Self {
        var bytes = Self()
        bytes.reserve(minimum: count)
        var word: UInt64 = 0
        for index in 0..<UInt(count) {
            if index.isMultiple(of: 8) {
                word = generator.next()
            }
            bytes.append(Element(UInt8(truncatingIfNeeded: word)))
            word >>= 8
        }
        return bytes
    }
}
