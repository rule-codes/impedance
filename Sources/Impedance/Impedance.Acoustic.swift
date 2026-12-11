extension Impedance {
    public enum Acoustic {}
}

extension Impedance.Acoustic: Quantity.Kind {
    public static var dimension: Quantity.Dimension { Quantity.Dimension(length: -4, mass: 1, time: -1) }
}

extension Impedance.Acoustic {
    public typealias Value<Scalar> = Tagged<Impedance.Acoustic, Scalar>
}
