extension Impedance {
    public enum Specific {}
}

extension Impedance.Specific: Quantity.Kind {
    public static var dimension: Quantity.Dimension { Quantity.Dimension(length: -2, mass: 1, time: -1) }
}

extension Impedance.Specific {
    public typealias Value<Scalar> = Tagged<Impedance.Specific, Scalar>
}
