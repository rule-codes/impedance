public import Quantity

extension Tagged::Tagged where Tag == Force, Underlying: FloatingPoint {
    @inlinable
    public static func / (lhs: Self, rhs: Velocity.Value<Underlying>) -> Impedance.Mechanical.Value<Underlying> {
        Impedance.Mechanical.amount(lhs.underlying / rhs.underlying)
    }
}
