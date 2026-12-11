import Humidity
import Quantity_Test_Support
import Testing

enum `Humidity Tests` {}

extension `Humidity Tests` {
    @Suite struct `Humidity is a kind of quantity in one (a pure number)` {
        @Test func `Its dimension is one`() {
            #expect(Humidity.dimension == Quantity.Dimension())
        }

        @Test func `An amount given in one (a pure number) keeps its scalar`() {
            #expect(Humidity.amount(2.5).underlying == 2.5)
        }

        @Test func `An amount of humidity is laid out exactly as its scalar`() {
            #expect(MemoryLayout<Humidity.Value<Double>>.size == MemoryLayout<Double>.size)
            #expect(MemoryLayout<Humidity.Value<Double>>.stride == MemoryLayout<Double>.stride)
            #expect(MemoryLayout<Humidity.Value<Double>>.alignment == MemoryLayout<Double>.alignment)
        }
    }

    enum Sibling: Quantity.Kind {
        static var dimension: Quantity.Dimension { Quantity.Dimension() }
    }

    @Suite struct `Amounts of humidity add, scale and compare as quantity gives every kind` {
        @Test func `Amounts of humidity add as quantity gives every kind`() {
            #expect(Quantity.Laws.addition(Humidity.self, 2.5, 4.0))
        }

        @Test func `Amounts of humidity scale as quantity gives every kind`() {
            #expect(Quantity.Laws.scaling(Humidity.self, 2.5, by: 3.0))
        }

        @Test func `Amounts of humidity compare as their scalars do`() {
            #expect(Humidity.amount(1.0) < Humidity.amount(2.0))
            #expect(Humidity.amount(2.0) == Humidity.amount(2.0))
        }

        @Test func `Amounts of humidity never mix with another kind of the same dimension`() {
            #expect(Sibling.dimension == Humidity.dimension)
            #expect(Humidity.Value<Double>.self != Tagged<Sibling, Double>.self)
        }
    }
}
