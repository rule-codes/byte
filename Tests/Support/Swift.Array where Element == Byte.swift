extension Swift.Array where Element == Byte {

    public static var every: Self {
        (UInt8.min...UInt8.max).map(Byte.init(bitPattern:))
    }
}
