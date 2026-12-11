extension Impedance {
    public enum Mechanical {}
}

extension Impedance.Mechanical: Quantity.Kind {
    public static var dimension: Quantity.Dimension { Quantity.Dimension(mass: 1, time: -1) }
}

extension Impedance.Mechanical {
    public typealias Value<Scalar> = Tagged<Impedance.Mechanical, Scalar>
}
