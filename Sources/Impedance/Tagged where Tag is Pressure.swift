public import Quantity

extension Tagged::Tagged where Tag == Pressure, Underlying: FloatingPoint {
    @inlinable
    public static func / (lhs: Self, rhs: Flow.Volume.Value<Underlying>) -> Impedance.Acoustic.Value<Underlying> {
        Impedance.Acoustic.amount(lhs.underlying / rhs.underlying)
    }
}

extension Tagged::Tagged where Tag == Pressure, Underlying: FloatingPoint {
    @inlinable
    public static func / (lhs: Self, rhs: Velocity.Value<Underlying>) -> Impedance.Specific.Value<Underlying> {
        Impedance.Specific.amount(lhs.underlying / rhs.underlying)
    }
}
