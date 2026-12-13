#if Ownership
    import Byte
    import Testing

    extension Byte {
        @Suite struct `Borrow Test` {}
    }

    extension Byte.`Borrow Test` {

        @Test
        func `Byte conforms to Ownership.Borrow.Protocol`() {
            requireBorrowProtocol(Byte.self)
        }

        @Test
        func `Byte's borrowed representation is a read-only span`() {
            let owner = Ownership.Unique(Byte(bitPattern: 0x2A))
            let borrowed: Byte.Borrowed = owner.span

            #expect(borrowed.count == 1)
            #expect(borrowed[0] == Byte(bitPattern: 0x2A))
        }
    }

    private func requireBorrowProtocol<T: Ownership.Borrow.`Protocol`>(_: T.Type) {}
#endif
