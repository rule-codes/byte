extension Swift.Collection<Byte> {

    @inlinable
    public func matches(secret: some Swift.Collection<Byte>) -> Bool {
        guard count == secret.count else { return false }
        var difference: UInt8 = 0
        for (byte, expected) in zip(self, secret) {
            difference |= byte.bitPattern ^ expected.bitPattern
        }
        return difference == 0
    }
}
