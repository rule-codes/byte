#if BitPattern
    import Bit
    import Byte
    import Bit_Pattern
    import Testing

    /// The eight typed bit positions, least significant first.
    private let positions: [Index<Bit>.Bounded<8>] = [0, 1, 2, 3, 4, 5, 6, 7]

    extension Byte {
        @Suite struct `Bit Test` {}
    }

    extension Byte.`Bit Test` {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
        @Suite struct Integration {}
    }

    extension Byte.`Bit Test`.Unit {
        @Test
        func `subscript reads least-significant bit first`() {
            let byte: Byte = Byte(bitPattern: 0b0000_0101)
            #expect(byte[0] == .one)
            #expect(byte[1] == .zero)
            #expect(byte[2] == .one)
            #expect(byte[3] == .zero)
        }

        @Test
        func `subscript reads most-significant bit`() {
            let byte: Byte = Byte(bitPattern: 0b1000_0000)
            #expect(byte[7] == .one)
            #expect(byte[6] == .zero)
            #expect(byte[0] == .zero)
        }

        @Test
        func `subscript over all-zero byte yields zero everywhere`() {
            let byte: Byte = Byte(bitPattern: 0x00)
            positions.forEach { index in
                #expect(byte[index] == .zero)
            }
        }

        @Test
        func `subscript over all-ones byte yields one everywhere`() {
            let byte: Byte = Byte(bitPattern: 0xFF)
            positions.forEach { index in
                #expect(byte[index] == .one)
            }
        }

        @Test
        func `subscript matches raw shift-and-mask for every byte and position`() {
            (UInt8.min...UInt8.max).forEach { value in
                let byte = Byte(value)
                positions.enumerated().forEach { shift, index in
                    let expected: Bit = (value >> UInt8(shift)) & 1 == 1 ? .one : .zero
                    #expect(byte[index] == expected)
                }
            }
        }
    }

    extension Byte.`Bit Test`.Unit {
        @Test
        func `bits wraps the underlying byte`() {
            let byte: Byte = Byte(bitPattern: 0b1011_0010)
            #expect(byte.bits.underlying == 0b1011_0010)
        }

        @Test
        func `bits popcount counts set bits`() {
            #expect((Byte(0b1011_0010).bits.popcount) == 4)
            #expect((Byte(0x00).bits.popcount) == 0)
            #expect((Byte(0xFF).bits.popcount) == 8)
        }

        @Test
        func `bits popcount matches nonzeroBitCount for every byte`() {
            (UInt8.min...UInt8.max).forEach { value in
                #expect(Byte(value).bits.popcount == value.nonzeroBitCount)
            }
        }
    }

    extension Byte.`Bit Test`.Integration {
        @Test
        func `subscript reconstructs the byte by folding the eight bits`() {
            (UInt8.min...UInt8.max).forEach { value in
                let byte = Byte(value)
                var reconstructed: UInt8 = 0
                positions.enumerated().forEach { shift, index in
                    if byte[index] == .one {
                        reconstructed |= UInt8(1) << UInt8(shift)
                    }
                }
                #expect(reconstructed == value)
            }
        }

        @Test
        func `bits popcount equals subscript-counted ones`() {
            (UInt8.min...UInt8.max).forEach { value in
                let byte = Byte(value)
                var ones = 0
                positions.forEach { index in
                    if byte[index] == .one {
                        ones += 1
                    }
                }
                #expect(byte.bits.popcount == ones)
            }
        }
    }

    extension Byte.`Bit Test`.`Edge Case` {
        @Test
        func `bits mask supports bitwise queries`() {
            let byte: Byte = Byte(bitPattern: 0b0000_1111)
            let lowNibble = Bit.Pattern<UInt8>.Mask.low(Index<Bit>.Count(UInt(4)))
            #expect(byte.bits.contains(lowNibble))
            #expect(byte.bits.intersects(lowNibble))
        }
    }
#endif
