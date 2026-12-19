public import Bit
public import Bit_Pattern
public import Finite
public import Index
public import Ordinal

@frozen
public struct Byte {

    @usableFromInline
    var storage: UInt8
}

extension Byte {

    @inlinable
    public init(bitPattern: UInt8) {
        self.storage = bitPattern
    }

    @inlinable
    public var bitPattern: UInt8 { storage }
}

extension Byte {

    @inlinable
    public init(repeating bit: Bit) {
        switch bit {
        case .zero: self.init(bitPattern: 0)
        case .one: self.init(bitPattern: .max)
        }
    }
}

extension Byte {

    @inlinable
    public init(
        _ bit: (Index<Bit>.Bounded<8>) -> Bit
    ) {
        self.init(repeating: .zero)
        for position in 0..<8 {
            let index = Self.index(position)
            self[index] = bit(index)
        }
    }
}

extension Byte {

    @inlinable
    public subscript(
        _ index: Index<Bit>.Bounded<8>
    ) -> Bit {
        get {
            let position = UInt8(truncatingIfNeeded: UInt64(index.underlying.underlying))
            return storage &>> position & 1 == 0 ? .zero : .one
        }
        set {
            let position = UInt8(truncatingIfNeeded: UInt64(index.underlying.underlying))
            let mask: UInt8 = 1 &<< position
            switch newValue {
            case .zero: storage &= ~mask
            case .one: storage |= mask
            }
        }
    }
}

extension Byte {
    @usableFromInline
    static func index(
        _ position: Int
    ) -> Index<Bit>.Bounded<8> {
        Index<Bit>.Bounded<8>(
            _unchecked: Finite.Ordinal<8>.init(_unchecked: Ordinal(UInt(position)))
        )
    }
}

extension Byte: Swift.Equatable {}

extension Byte: Swift.Hashable {}

extension Byte {
    @inlinable
    public var bits: Bit.Pattern<UInt8>.Mask {
        get { Bit.Pattern<UInt8>.Mask(bitPattern) }
        set { self = Byte(bitPattern: newValue.underlying) }
    }
}
