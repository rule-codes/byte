#if Collection
    import Carrier
    import Byte
    import Collection
    import Iterator
    import Testing

    private typealias ByteSourceIterator = Iterator.Chunk<Byte>

    private struct ByteSource: Collection.`Protocol`, Sendable {
        let bytes: [Byte]

        var startIndex: Int { bytes.startIndex }

        var endIndex: Int { bytes.endIndex }

        subscript(position: Int) -> Byte { bytes[position] }

        func index(after i: Int) -> Int { bytes.index(after: i) }

        @_lifetime(borrow self)
        borrowing func makeIterator() -> ByteSourceIterator {
            ByteSourceIterator(bytes.span)
        }
    }

    enum `Swift.String+Collection Tests` {}

    extension `Swift.String+Collection Tests` {
        @Suite
        struct `Strings decode a borrowing collection of bytes as UTF8` {
            @Suite struct Unit {}
            @Suite struct `Edge Case` {}
            @Suite struct Integration {}
        }
    }

    extension `Swift.String+Collection Tests`.`Strings decode a borrowing collection of bytes as UTF8`.Unit {
        @Test
        func `decodes a byte-collection of "hi" to the string "hi"`() {
            let bytes: [Byte] = [Byte(bitPattern: 0x68), Byte(bitPattern: 0x69)]
            let collection = ByteSource(bytes: bytes)

            #expect(String(utf8: collection) == "hi")
        }

        @Test
        func `decodes a multi-byte UTF-8 collection`() {

            let bytes: [Byte] = [
                Byte(bitPattern: 0x41), Byte(bitPattern: 0xC3), Byte(bitPattern: 0xA9),
            ]
            let collection = ByteSource(bytes: bytes)

            #expect(String(utf8: collection) == "Aé")
        }
    }

    extension `Swift.String+Collection Tests`.`Strings decode a borrowing collection of bytes as UTF8`.`Edge Case` {
        @Test
        func `empty byte-collection decodes to the empty string`() {
            let collection = ByteSource(bytes: [])

            #expect(String(utf8: collection).isEmpty)
        }
    }
#endif
