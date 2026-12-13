public import Bit
public import Finite
public import Ordinal
public import Tagged

extension Tagged where Tag == Bit, Underlying == Finite.Ordinal<8> {

    @inlinable
    public static var first: Self {
        Self(_unchecked: Finite.Ordinal<8>.init(_unchecked: Ordinal(UInt(0))))
    }

    @inlinable
    public static var last: Self {
        Self(_unchecked: Finite.Ordinal<8>.init(_unchecked: Ordinal(UInt(7))))
    }
}
