public import Quantity

extension Tagged::Tagged where Tag == Velocity, Underlying: Numeric {
    @inlinable
    public static func * (lhs: Self, rhs: Density.Value<Underlying>) -> Impedance.Specific.Value<Underlying> {
        Impedance.Specific.amount(lhs.underlying * rhs.underlying)
    }
}
