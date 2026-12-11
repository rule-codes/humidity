@frozen public enum Humidity {}

extension Humidity: Quantity.Kind {
    public static var dimension: Quantity.Dimension { Quantity.Dimension() }
}

extension Humidity {
    public typealias Value<Scalar> = Tagged<Humidity, Scalar>
}
